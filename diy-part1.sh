#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#

# 添加 AdGuardHome 源（若上游/feeds 已自带且冲突，可按需注释）
# if ! grep -q "luci-app-adguardhome" feeds.conf.default; then
#   echo "src-git adguardhome https://github.com/sirpdboy/luci-app-adguardhome.git" >> feeds.conf.default
# fi
