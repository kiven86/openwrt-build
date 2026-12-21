#!/bin/bash
# Runs inside the openwrt source tree, after feeds install and before make defconfig.
# Uncomment / add whatever tweaks you need.

# Default LAN IP: 192.168.80.1/24 (subnet 192.168.80.0/24)
sed -i 's/192.168.1.1/192.168.80.1/g' package/base-files/files/bin/config_generate
# Default hostname
# sed -i "s/hostname='OpenWrt'/hostname='OpenWrt-K66'/g" package/base-files/files/bin/config_generate

echo "diy.sh finished"
