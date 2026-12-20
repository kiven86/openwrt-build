#!/bin/bash
# Runs inside the openwrt source tree, after feeds install and before make defconfig.
# Uncomment / add whatever tweaks you need.

# Default LAN IP and hostname
# sed -i 's/192.168.1.1/192.168.60.1/g' package/base-files/files/bin/config_generate
# sed -i "s/hostname='OpenWrt'/hostname='OpenWrt-K66'/g" package/base-files/files/bin/config_generate

echo "diy.sh finished"
