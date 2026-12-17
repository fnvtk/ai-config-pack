#!/bin/bash

# 同一份文本同时传 GitHub 和本地 Gitea（gitea.quwanzhi.com）
# 用法：在本仓库目录里 bash sync-both.sh
# 第一次：先把下面 GITEA_USER 改成你的 Gitea 账号，或手动 git remote add gitea https://gitea.quwanzhi.com/你的账号/ai-config-pack.git

set -e

cd "$(dirname "$0")"

GITEA_USER="${GITEA_USER:-fnvtk}"

if ! git remote get-url github >/dev/null 2>&1; then
git remote add github https://github.com/fnvtk/ai-config-pack.git
fi

if ! git remote get-url gitea >/dev/null 2>&1; then
git remote add gitea "https://gitea.quwanzhi.com/${GITEA_USER}/ai-config-pack.git"
echo "已加 Gitea 远程：https://gitea.quwanzhi.com/${GITEA_USER}/ai-config-pack.git（账号不对就 git remote set-url gitea 改）"
fi

echo "== 推 GitHub =="

git push github HEAD:main

echo "== 推 Gitea =="

git push gitea HEAD:main

echo "两边都推完。GitHub 一键链接：curl -fsSL https://raw.githubusercontent.com/fnvtk/ai-config-pack/main/install.sh | bash"
