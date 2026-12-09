#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#

# Modify default IP
#sed -i 's/192.168.1.1/192.168.50.5/g' package/base-files/files/bin/config_generate

# Modify default theme
#sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' feeds/luci/collections/luci/Makefile

# Modify hostname
#sed -i 's/OpenWrt/P3TERX-Router/g' package/base-files/files/bin/config_generate

# 强制 OpenWrt 编译时借用宿主机（GitHub）已有的 node 和 python3，不进行本地二次编译
sed -i 's/option lang .*/option lang zh_cn/' package/base-files/files/etc/config/luci 2>/dev/null || \
sed -i 's/luci.main.lang=.*/luci.main.lang=zh_cn/' package/base-files/files/etc/config/luci
