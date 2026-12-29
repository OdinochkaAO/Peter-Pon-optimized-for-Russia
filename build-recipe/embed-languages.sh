#!/usr/bin/env bash
# Embed the language packages into the image itself, on top of Peter-Pon r709.
#
# The native way: add the packages to the device's DEVICE_PACKAGES in falcon.mk, so the
# image build installs them into the rootfs exactly as any other package. The pages then
# have the language from the first boot, a reset to defaults keeps it, and it survives
# sysupgrade (the image is replaced, the language is inside it).
#
# Idempotent: running it again finds the packages already listed and changes nothing.
# Run from the OpenWrt tree (/work/project/openwrt).
set -Eeuo pipefail
cd /work/project/openwrt

LANGS="${PIPELINE_LANGUAGES:-ru}"
MK=target/linux/lantiq/image/falcon.mk
[ -f "$MK" ] || { echo "ERROR: $MK not found" >&2; exit 1; }

# The packages to add, as luci-i18n-peterpon-<code>.
ADD=""
for l in $LANGS; do
  ADD="$ADD luci-i18n-peterpon-$l"
done
ADD="$(echo $ADD)"

echo "languages to embed: $ADD"

# 1. the device definition must exist
grep -q '^define Device/huawei_ma5671a$' "$MK" || { echo "ERROR: Device/huawei_ma5671a not found" >&2; exit 1; }

# 2. add to DEVICE_PACKAGES inside that device block only
python3 - "$MK" "$ADD" <<'PY'
import re, sys
path, add = sys.argv[1], sys.argv[2].split()
src = open(path, encoding='utf-8').read()
lines = src.splitlines(keepends=True)

start = next(i for i, l in enumerate(lines) if l.startswith('define Device/huawei_ma5671a'))
end = next(i for i in range(start + 1, len(lines)) if lines[i].startswith('endef'))

idx = None
for i in range(start, end):
    if re.match(r'\s*DEVICE_PACKAGES\s*:=', lines[i]):
        idx = i
        break
if idx is None:
    # no DEVICE_PACKAGES line yet: add one just before endef
    lines.insert(end, '  DEVICE_PACKAGES := ' + ' '.join(add) + '\n')
    open(path, 'w', encoding='utf-8').write(''.join(lines))
    print('added DEVICE_PACKAGES:', ' '.join(add))
    sys.exit(0)

cur = lines[idx].rstrip('\n')
have = cur.split(':=', 1)[1].split()
missing = [p for p in add if p not in have]
if not missing:
    print('already embedded:', ' '.join(add))
    sys.exit(0)
lines[idx] = cur.rstrip() + ' ' + ' '.join(missing) + '\n'
open(path, 'w', encoding='utf-8').write(''.join(lines))
print('added to DEVICE_PACKAGES:', ' '.join(missing))
PY

# 3. prove the result
for l in $LANGS; do
  awk '/^define Device\/huawei_ma5671a$/,/^endef$/' "$MK" | grep -q "luci-i18n-peterpon-$l" \
    || { echo "ERROR: luci-i18n-peterpon-$l is not in the device's DEVICE_PACKAGES" >&2; exit 1; }
  echo "ok  luci-i18n-peterpon-$l in Device/huawei_ma5671a"
done

# 4. select the packages into the image.
# DEVICE_PACKAGES alone is not enough: image.mk only merges it into the rootfs when
# TARGET_PER_DEVICE_ROOTFS is on, and this target has one profile. The package's own
# config symbol is what the rootfs package list is built from, so set it to y.
for l in $LANGS; do
  sym="CONFIG_PACKAGE_luci-i18n-peterpon-$l"
  if grep -qE "^${sym}=y$" .config; then
    echo "ok  ${sym}=y"
  else
    if grep -qE "^${sym}=" .config; then
      sed -i -E "s/^${sym}=.*/${sym}=y/" .config
    else
      printf '%s=y\n' "$sym" >> .config
    fi
    grep -qE "^${sym}=y$" .config || { echo "ERROR: could not set ${sym}=y" >&2; exit 1; }
    echo "set ${sym}=y"
  fi
done

echo EMBED-DONE
