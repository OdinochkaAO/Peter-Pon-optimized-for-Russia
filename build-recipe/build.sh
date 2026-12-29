#!/usr/bin/env bash
# Build the Peter-Pon sysupgrade image for the Huawei MA5671A with default address 192.168.1.10.
# Mounts: /work (docker volume ppbuild, re-used), /scripts (this folder, ro), /backup (vendor dump, ro), /out (result).
# The version comes from the environment (PIPELINE_TAG / PIPELINE_COMMIT), set by 02-build.ps1.
set -Eeuo pipefail
export DEBIAN_FRONTEND=noninteractive FORCE_UNSAFE_CONFIGURE=1

exec > >(tee -a /out/build.log) 2>&1
trap 'rc=$?; trap - EXIT; echo "$rc" > /out/BUILD_EXIT_CODE; exit "$rc"' EXIT

JOBS="${JOBS:-12}"
TAG="${PIPELINE_TAG:?PIPELINE_TAG is required}"
SRC_COMMIT="${PIPELINE_COMMIT:?PIPELINE_COMMIT is required}"
IMAGE=openwrt-lantiq-falcon-huawei_ma5671a-erofs-sysupgrade.bin
say() { printf '\n[%s] %s\n' "$(date -u +%FT%TZ)" "$*"; }

say "prepare tree for ${TAG} (${SRC_COMMIT})"
bash /scripts/prep.sh "$TAG" "$SRC_COMMIT"

cd /work/project/openwrt

say "local changes (default address)"
bash /scripts/customize.sh

say "languages embedded in the image"
bash /scripts/embed-languages.sh

say "vendor files from the saved vendor firmware dump (no module needed)"
./scripts/fetch-vendor-files.py --image /backup/sfp-linux_slot0.bin
./scripts/fetch-vendor-files.py --check

say "make -j${JOBS}"
if ! make -j"${JOBS}" 2>&1 | tail -n 400 > /tmp/make.tail; then
  cat /tmp/make.tail
  say "make failed; re-running serially to capture the first error"
  make -j1 V=s 2>&1 | tail -n 200
  exit 1
fi
tail -n 30 /tmp/make.tail

P="bin/targets/lantiq/falcon/${IMAGE}"
[ -s "$P" ] || { echo "ERROR: image missing: $P" >&2; exit 1; }

# The languages must really be inside the image, not only built as packages.
IMAGE_LANGS="${PIPELINE_LANGUAGES:-ru}"
say "verify the languages are in the image"
MANIFEST="bin/targets/lantiq/falcon/openwrt-lantiq-falcon-huawei_ma5671a.manifest"
[ -s "$MANIFEST" ] || { echo "ERROR: image manifest missing: $MANIFEST" >&2; exit 1; }
for lang in $IMAGE_LANGS; do
  if grep -q "^luci-i18n-peterpon-${lang} " "$MANIFEST"; then
    echo "ok  luci-i18n-peterpon-${lang} is in the image"
  else
    echo "ERROR: luci-i18n-peterpon-${lang} is NOT in the image manifest" >&2
    exit 1
  fi
done

say "stage"
install -m 0644 "$P" "/out/${IMAGE}"
install -m 0755 /work/project/src/install/install.sh /out/install.sh

# The same language packages are also shipped beside the image, so a module that was
# upgraded from an older build can get the language without reflashing.
mkdir -p /out/languages
LANG_LIST=""
for lang in $IMAGE_LANGS; do
  apk="$(ls bin/packages/*/base/luci-i18n-peterpon-"${lang}"-*.apk 2>/dev/null | head -1 || true)"
  if [ -z "$apk" ]; then
    echo "ERROR: language package for '${lang}' was not built" >&2
    exit 1
  fi
  install -m 0644 "$apk" "/out/languages/$(basename "$apk")"
  LANG_LIST="${LANG_LIST}${lang} "
  echo "language ${lang}: $(basename "$apk") ($(stat -c %s "$apk") bytes)"
done
LANG_LIST="$(echo $LANG_LIST)"

(cd /out && sha256sum "${IMAGE}" install.sh > SHA256SUMS)
(cd /out && sha256sum languages/*.apk >> SHA256SUMS)

# OpenWrt's own metadata for this build, so the release name and doc can quote it.
# version.buildinfo holds the bare revision, e.g. "r39658-228299a66a".
REV="$(head -n1 bin/targets/lantiq/falcon/version.buildinfo 2>/dev/null | tr -d '[:space:]' || true)"
# The kernel version is not in config.buildinfo; take it from the uImage header name
# ("Peter-Pon rNNN OpenWrt 6.18.68") and fall back to the .config major.minor.
KVER="$(strings -n 8 "/out/${IMAGE}" 2>/dev/null | grep -oE 'OpenWrt [0-9]+\.[0-9]+\.[0-9]+' | head -1 | awk '{print $2}' || true)"
if [ -z "$KVER" ]; then
  KVER="$(grep -oE '^CONFIG_LINUX_[0-9]+_[0-9]+=y' .config | head -1 | sed -E 's/^CONFIG_LINUX_([0-9]+)_([0-9]+)=y/\1.\2/' || true)"
fi

{
  echo "Peter-Pon tag: ${TAG} (commit ${SRC_COMMIT}), OpenWrt pin $(cat /work/project/src/openwrt.pin 2>/dev/null)"
  echo "OpenWrt revision: ${REV}"
  echo "Kernel: ${KVER}"
  echo "Languages embedded in the image: ${LANG_LIST}"
  echo "Local change: default management address 192.168.1.10/24 (board.d/02_network, omng_lct.h, texts); see customize.sh"
  echo "Vendor files taken from: sfp-linux_slot0.bin (saved vendor firmware dump), not from a running module"
  echo "Identity in image: none (no GPON serial, PLOAM password, LOID, MAC or password hash)"
  echo "Built UTC: $(date -u +%FT%TZ)"
  echo "Image: ${IMAGE}  bytes: $(stat -c %s "/out/${IMAGE}")"
  echo "Image SHA256: $(sha256sum "/out/${IMAGE}" | cut -d' ' -f1)"
  echo "Installer SHA256: $(sha256sum /out/install.sh | cut -d' ' -f1)"
} > /out/BUILD-INFO.txt
cat /out/BUILD-INFO.txt

say "SUCCESS"
