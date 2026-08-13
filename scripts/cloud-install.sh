#!/usr/bin/env bash
set -euo pipefail

# Idempotent Cloud Agent bootstrap. Safe on revisions that do not yet
# contain the WeChat long-form project.
APP="wechat/第一口辅食指南"

if [[ -f "${APP}/package-lock.json" ]]; then
  npm ci --prefix "${APP}"
else
  echo "skip npm ci: ${APP} not in this revision"
fi
