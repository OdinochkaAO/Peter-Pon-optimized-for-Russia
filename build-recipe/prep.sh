#!/usr/bin/env bash
# Prepare (or verify) the pinned Peter-Pon tree inside the Docker volume.
#
# Usage: prep.sh <TAG> <COMMIT>
#
# Version-aware and re-using:
#   * same tag as the tree already in the volume -> keep the tree (incremental build);
#   * different tag                         -> fetch that tag and rebuild the tree,
#                                              keeping dl/ so sources are not downloaded again.
# The tag is always checked against the expected commit before anything is built.
set -Eeuo pipefail
export DEBIAN_FRONTEND=noninteractive

TAG="${1:?usage: prep.sh <TAG> <COMMIT>}"
SRC_COMMIT="${2:?usage: prep.sh <TAG> <COMMIT>}"

PROJECT=/work/project
BUILD="$PROJECT/openwrt"
STAMP="$PROJECT/.peterpon-version"     # the tag currently prepared in the volume

say() { printf '\n[%s] %s\n' "$(date -u +%FT%TZ)" "$*"; }

# ---- 1. build dependencies ---------------------------------------------------
# Every run starts a fresh container from the image, so installed packages never
# persist in the volume. Detect them by presence instead of by a marker file.
if command -v gcc >/dev/null 2>&1 && command -v git >/dev/null 2>&1 && command -v python3 >/dev/null 2>&1; then
  say "Build dependencies already present in this container; skipping apt"
else
  say "Installing OpenWrt build dependencies"
  apt-get update -qq
  apt-get install -y -qq --no-install-recommends \
    bash bc bzip2 ca-certificates clang cpio curl file flex g++ g++-multilib \
    gcc gcc-multilib gawk gettext git libelf-dev libncurses5-dev libncursesw5-dev libssl-dev \
    libxml-parser-perl libzstd-dev make openssh-client patch perl python3 python3-dev \
    python3-distutils python3-setuptools rsync sshpass swig time unzip wget xz-utils xsltproc \
    zlib1g-dev squashfs-tools erofs-utils >/dev/null
fi

# The pinned APK packager invokes handler.sh, which uses Bash's `export -n`.
# This changes /bin/sh only inside the disposable build container.
ln -sf /bin/bash /bin/sh

mkdir -p "$PROJECT"
cd "$PROJECT"

# ---- 2. pin check (always, before touching the tree) -------------------------
# The network to GitHub is not always stable; retry before calling it a hard failure.
say "Checking that tag ${TAG} points at the expected commit"
remote=""
for attempt in 1 2 3 4 5; do
  # "|| true": under set -e a failed lookup would end the script here and the retries below would never run.
  # An annotated tag lists the tag object on refs/tags/<tag> and the commit on refs/tags/<tag>^{}; either is accepted.
  remote="$(git ls-remote https://github.com/metal-stress/peter-pon-openwrt-falcon.git "refs/tags/${TAG}" "refs/tags/${TAG}^{}" 2>/dev/null | awk '{print $1}' || true)"
  [ -n "$remote" ] && break
  echo "  pin check attempt ${attempt} failed (no answer from GitHub); retrying in $((attempt * 5)) s"
  sleep $((attempt * 5))
done
if ! printf '%s\n' "$remote" | grep -qx "$SRC_COMMIT"; then
  echo "ERROR: tag ${TAG} points at '${remote:-<unreachable>}', expected '$SRC_COMMIT'" >&2
  echo "       Refusing to build an unpinned tree." >&2
  exit 1
fi
echo "pin OK: ${TAG} -> ${SRC_COMMIT}"

# ---- 3. is the volume already on this version? -------------------------------
PREPARED_TAG=""
[ -f "$STAMP" ] && PREPARED_TAG="$(cat "$STAMP" | tr -d '[:space:]')"

if [ "$PREPARED_TAG" = "$TAG" ] && [ -f "$BUILD/.config" ]; then
  say "Peter-Pon ${TAG} is already prepared in the volume (incremental build)"
  if [ -f "$PROJECT/src/openwrt.pin" ]; then
    echo "OpenWrt pin: $(cat "$PROJECT/src/openwrt.pin")"
  fi
  echo PREP-DONE
  exit 0
fi

if [ -n "$PREPARED_TAG" ]; then
  say "Version changed: ${PREPARED_TAG} -> ${TAG}; rebuilding the tree"
else
  say "No prepared tree in the volume; preparing ${TAG}"
fi

# ---- 4. fetch the source -----------------------------------------------------
# Always replace src/ so a stale tree can never be built under a new tag.
say "Fetching Peter-Pon ${TAG}"
rm -rf "$PROJECT/src" /tmp/pp.tgz
mkdir -p "$PROJECT/src"
curl -fL --retry 5 --retry-all-errors --retry-delay 5 --connect-timeout 30 \
  --speed-limit 1024 --speed-time 60 \
  "https://codeload.github.com/metal-stress/peter-pon-openwrt-falcon/tar.gz/refs/tags/${TAG}" \
  -o /tmp/pp.tgz
[ -s /tmp/pp.tgz ] || { echo "ERROR: ${TAG} archive is empty or was not downloaded" >&2; exit 1; }
tar -xzf /tmp/pp.tgz --strip-components=1 -C "$PROJECT/src"
[ -f "$PROJECT/src/setup.sh" ] || { echo "ERROR: ${TAG} archive has no setup.sh" >&2; exit 1; }

# ---- 5. rebuild the OpenWrt tree ---------------------------------------------
# setup.sh clones OpenWrt at the pinned commit and applies this version's patches and
# tree/ packages. dl/ (downloaded sources) is kept so the rebuild does not re-download.
say "Rebuilding the OpenWrt tree for ${TAG} (dl/ is kept)"
if [ -d "$BUILD/dl" ]; then
  mv "$BUILD/dl" "$PROJECT/dl.keep"
fi
rm -rf "$BUILD"
cd "$PROJECT/src"
./setup.sh "$BUILD" || true

# setup.sh runs 'feeds update -a', which does NOT stop on a failed feed: a transient TLS error while
# cloning one feed (git.openwrt.org is flaky) leaves feeds/<name> missing, and 'make defconfig' then
# produces no .config at all. Repair the missing feeds and run the configuration step again.
if [ -d "$BUILD" ] && [ ! -f "$BUILD/.config" ]; then
  say "setup.sh left no .config; checking the feeds and retrying"
  cd "$BUILD"
  missing=""
  while read -r _ name url _; do
    case "$name" in ''|'#'*) continue ;; esac
    [ -d "feeds/$name" ] || missing="$missing $name"
  done < feeds.conf
  if [ -n "$missing" ]; then
    say "feeds missing:$missing - updating again"
    ./scripts/feeds update -a || true
  fi
  cp "$PROJECT/src/config.seed" .config
  make defconfig || true
  cd "$PROJECT/src"
fi
if [ -d "$PROJECT/dl.keep" ]; then
  mkdir -p "$BUILD"
  # Keep whichever is larger: the freshly created dl/ or the one carried over.
  if [ -d "$BUILD/dl" ]; then
    cp -an "$PROJECT/dl.keep/." "$BUILD/dl/" 2>/dev/null || true
    rm -rf "$PROJECT/dl.keep"
  else
    mv "$PROJECT/dl.keep" "$BUILD/dl"
  fi
fi
[ -f "$BUILD/.config" ] || {
  echo "ERROR: setup.sh did not produce .config for ${TAG}" >&2
  if [ -d "$BUILD/feeds" ]; then
    while read -r _ name url _; do
      case "$name" in ''|'#'*) continue ;; esac
      [ -d "$BUILD/feeds/$name" ] || echo "  feed '$name' was never cloned ($url)" >&2
    done < "$BUILD/feeds.conf"
  fi
  exit 1
}

# ---- 6. record the prepared version -----------------------------------------
printf '%s\n' "$TAG" > "$STAMP"
if [ -f "$PROJECT/src/openwrt.pin" ]; then
  echo "OpenWrt pin: $(cat "$PROJECT/src/openwrt.pin")"
fi

echo PREP-DONE
