#!/usr/bin/env bash
# 把 Cloud Agent / 开发机配成简体中文：语言、字体、上海时区、Git 中文路径。
# 可重复执行。
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

sudo apt-get update -qq
sudo apt-get install -y --no-install-recommends \
  locales \
  language-pack-zh-hans \
  fonts-noto-cjk \
  fonts-wqy-microhei \
  tzdata

if ! grep -q '^zh_CN.UTF-8 UTF-8' /etc/locale.gen; then
  sudo sed -i 's/^# *zh_CN.UTF-8 UTF-8/zh_CN.UTF-8 UTF-8/' /etc/locale.gen
  grep -q 'zh_CN.UTF-8 UTF-8' /etc/locale.gen || echo 'zh_CN.UTF-8 UTF-8' | sudo tee -a /etc/locale.gen >/dev/null
fi
sudo locale-gen zh_CN.UTF-8
sudo update-locale LANG=zh_CN.UTF-8 LANGUAGE=zh_CN:zh

sudo ln -sf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime
echo Asia/Shanghai | sudo tee /etc/timezone >/dev/null
sudo dpkg-reconfigure -f noninteractive tzdata >/dev/null

sudo tee /etc/profile.d/zh-cn.sh >/dev/null << 'EOF'
export LANG=zh_CN.UTF-8
export LANGUAGE=zh_CN:zh
export TZ=Asia/Shanghai
unset LC_ALL
EOF
sudo chmod 644 /etc/profile.d/zh-cn.sh

if grep -q '^LC_ALL=' /etc/environment 2>/dev/null; then
  sudo sed -i '/^LC_ALL=/d' /etc/environment
fi
grep -q '^LANG=zh_CN.UTF-8' /etc/environment 2>/dev/null || echo 'LANG=zh_CN.UTF-8' | sudo tee -a /etc/environment >/dev/null
grep -q '^LANGUAGE=' /etc/environment 2>/dev/null || echo 'LANGUAGE=zh_CN:zh' | sudo tee -a /etc/environment >/dev/null
grep -q '^TZ=' /etc/environment 2>/dev/null || echo 'TZ=Asia/Shanghai' | sudo tee -a /etc/environment >/dev/null

git config --global core.quotepath false
git config --global i18n.commitEncoding utf-8
git config --global i18n.logOutputEncoding utf-8

echo "简体中文环境已就绪：$(TZ=Asia/Shanghai date '+%Y年%m月%d日 %H:%M %Z')"
locale -a | grep -q '^zh_CN.utf8$'
test -f /usr/share/fonts/opentype/noto/NotoSansCJK-Regular.ttc
