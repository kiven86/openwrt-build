#!/bin/bash
# Runs inside the openwrt source tree, after feeds install and before make defconfig.
# Uncomment / add whatever tweaks you need.

# Default LAN IP: 192.168.80.1/24 (subnet 192.168.80.0/24)
sed -i 's/192.168.1.1/192.168.80.1/g' package/base-files/files/bin/config_generate
# Default hostname
# sed -i "s/hostname='OpenWrt'/hostname='OpenWrt-K66'/g" package/base-files/files/bin/config_generate

# WAN zone: allow inbound (input REJECT -> ACCEPT), scoped to the wan zone block only
sed -i '/option name[[:space:]]*wan$/,/option forward/ s/option input[[:space:]]*REJECT/option input\t\tACCEPT/' \
	package/network/config/firewall/files/firewall.config

# Allow WAN-side TCP 22 (SSH) and 80 (HTTP) to the router
cat >> package/network/config/firewall/files/firewall.config <<'EOF'

config rule
	option name		Allow-WAN-SSH
	option src		wan
	option proto		tcp
	option dest_port	22
	option target		ACCEPT

config rule
	option name		Allow-WAN-HTTP
	option src		wan
	option proto		tcp
	option dest_port	80
	option target		ACCEPT
EOF

# Argon theme: cannot be used as a feed because its Makefile sits at the repo root
# (feeds' scan.mk strips "feeds/<name>/" and expects "<pkgdir>/Makefile", so a root
# Makefile produces a bogus package name and the feed is ignored). Clone it as a
# local package under package/ instead. luci.mk derives PKG_NAME from the directory
# name ($(notdir $(CURDIR))), so the directory MUST be named luci-theme-argon.
# Its uci-defaults sets itself as the default theme on first boot.
rm -rf package/argon package/luci-theme-argon
git clone --depth 1 --branch v3.2.2 https://github.com/jerrykuku/luci-theme-argon.git package/luci-theme-argon

echo "diy.sh finished"
