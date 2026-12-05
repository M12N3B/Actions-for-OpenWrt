#!/bin/bash
#
# Runs inside the openwrt/ source tree AFTER feeds are installed and your .config is copied in,
# but BEFORE `make defconfig`.
#
# NOTE: `make defconfig` rewrites .config and silently drops/overrides unknown or conflicting
# symbols, so sed-patching .config here is unreliable. Put your final choices in the committed
# .config file instead (generate it with `make menuconfig && ./scripts/diffconfig.sh`).
# Use this script for source-tree changes: default IP, hostname, patches, extra package clones.
#

# Default LAN IP
# sed -i 's/192.168.1.1/192.168.50.5/g' package/base-files/files/bin/config_generate

# Default hostname
# sed -i 's/OpenWrt/MyRouter/g' package/base-files/files/bin/config_generate

# Pull in an extra package that is not in any feed
# git clone --depth 1 https://github.com/jerrykuku/luci-theme-argon package/luci-theme-argon
