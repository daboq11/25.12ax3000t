#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#

# 修改默认 LAN IP（与 Release 说明保持一致，如需 192.168.1.1 可注释本行）
sed -i 's/192.168.1.1/192.168.123.1/g' package/base-files/files/bin/config_generate

# 浅克隆更新 Go 语言环境（25.12 分支若不需要 24.x 可视编译情况调整）
rm -rf feeds/packages/lang/golang
git clone --depth 1 https://github.com/sbwml/packages_lang_golang -b 24.x feeds/packages/lang/golang

# 更新并安装 adguardhome 插件包
./scripts/feeds update adguardhome
./scripts/feeds install -a -p adguardhome
