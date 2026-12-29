#!/usr/bin/env bash
# Copy the module-specific install scripts out of the prepared Peter-Pon tree so the
# release folders get the right ones (run inside the ubuntu:22.04 container, /work mounted).
# The Nokia G-010S-A converts its flash layout with g010sa.sh; the MA5671A uses install.sh.
set -Eeuo pipefail

SRC=/work/project/src/install
DST="${1:-/out-install}"
mkdir -p "$DST"

for f in g010sa.sh g010sa_pc.sh G010SA.txt pmg3000.sh pmg3000_pc.sh PMG3000.txt install.sh; do
  if [ -f "$SRC/$f" ]; then
    install -m 0755 "$SRC/$f" "$DST/$f" 2>/dev/null || install -m 0644 "$SRC/$f" "$DST/$f"
    echo "copied $f"
  fi
done

# Sanity: the Nokia converter and the generic installer must both be there.
[ -f "$DST/g010sa.sh" ]    || { echo "ERROR: g010sa.sh missing" >&2; exit 1; }
[ -f "$DST/install.sh" ]   || { echo "ERROR: install.sh missing" >&2; exit 1; }
echo INSTALL-FILES-DONE
