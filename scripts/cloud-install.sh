#!/usr/bin/env bash
set -euo pipefail

# 云端环境幂等安装。当前版本若还没有公众号长图项目，会跳过。
APP="wechat/第一口辅食指南"

if [[ -f "${APP}/package-lock.json" ]]; then
  npm ci --prefix "${APP}"
else
  echo "skip npm ci: ${APP} not in this revision"
fi
