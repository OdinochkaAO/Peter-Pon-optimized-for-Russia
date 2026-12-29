#!/usr/bin/env bash
# The only local change on top of Peter-Pon r708: the stick's default management address is
# 192.168.1.10 (first boot, after "Reset to defaults", after a sysupgrade) instead of 192.168.1.1.
# Nothing else is changed. Idempotent: running it again on an already-customised tree is a no-op.
# Run from the OpenWrt tree (/work/project/openwrt). No GPON identity is ever put in the image.
set -Eeuo pipefail
cd /work/project/openwrt

NEW=192.168.1.10
OLD='192\.168\.1\.1'
NEW_RE="${NEW//./\\.}"

real() { readlink -f "$1"; }

# edit FILE SED-EXPR EXPECT-GREP : apply, then prove the result is there.
edit() {
  local f; f="$(real "$1")"
  [ -f "$f" ] || { echo "MISSING $1" >&2; exit 1; }
  sed -i -E "$2" "$f"
  grep -qE "$3" "$f" || { echo "EDIT FAILED: $1" >&2; exit 1; }
  echo "ok  $1"
}

# 1. first boot / defaults: the logical network 'lct' (the port towards the router)
edit target/linux/lantiq/falcon/base-files/etc/board.d/02_network \
  "s/ipaddr '${OLD}' netmask/ipaddr '${NEW}' netmask/" "ipaddr '${NEW_RE}' netmask"

# 2. "Reset to defaults", unit_env reset, config_onu and the monitor restore the address from here
edit package/gpon/omci-utils-ng/src/src/common/omng_lct.h \
  "s/#define OMNG_LCT_DEFAULT_ADDR \"${OLD}\"/#define OMNG_LCT_DEFAULT_ADDR \"${NEW}\"/" "OMNG_LCT_DEFAULT_ADDR \"${NEW_RE}\""

# 3. texts that quote the default
edit package/gpon/omci-utils-ng/src/src/config_onu/config_onu.c \
  "s/put the LCT address back to ${OLD},/put the LCT address back to ${NEW},/" "back to ${NEW_RE},"
edit package/luci-app-gpon/htdocs/luci-static/resources/view/gpon/flash.js \
  "s/lct\.address \|\| '${OLD}'/lct.address || '${NEW}'/g" "lct\.address \|\| '${NEW_RE}'"

# 4. pre-init address (unused by this board: 11_falcon_no_preinit_net, kept consistent)
sed -i -E "s/^CONFIG_TARGET_PREINIT_IP=.*/CONFIG_TARGET_PREINIT_IP=\"${NEW}\"/" .config
grep -q "CONFIG_TARGET_PREINIT_IP=\"${NEW}\"" .config && echo "ok  .config PREINIT_IP"

# 5. nothing may still default to the old address
if grep -rnIE "(ipaddr '|DEFAULT_ADDR \"|lct\.address \|\| ')192\.168\.1\.1([^0-9]|$)" \
     target/linux/lantiq/falcon package/gpon package/luci-app-gpon 2>/dev/null; then
  echo "ERROR: the old default address is still present" >&2
  exit 1
fi

echo CUSTOMIZE-DONE
