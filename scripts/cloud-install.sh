#!/usr/bin/env bash
# Cloud Agent 安装：先配简体中文，再按需安装本仓库依赖。
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

bash "$ROOT/scripts/setup-zh-cn.sh"

APP="wechat/第一口辅食指南"
if [[ -f "${APP}/package-lock.json" ]]; then
  npm ci --prefix "${APP}"
else
  echo "跳过 npm ci：当前版本还没有公众号长图项目"
fi
