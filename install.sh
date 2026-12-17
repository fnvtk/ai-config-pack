#!/bin/bash

# AI 一键安装 Mac/Linux：curl -fsSL https://raw.githubusercontent.com/fnvtk/ai-config-pack/main/install.sh | bash

# 工作流：第一步先装 Clash + 填 VPN 订阅，外网通了再并行下载其余 App 和配置

# API Key 和 VPN 订阅由你粘贴、只写本地，不上传、不写日志

# 预计时间：Clash 先行 3-5 分钟；其余 App 并行下载安装 10-15 分钟；登录填 Key 约 5 分钟；合计约 12-25 分钟

set -e

START=$SECONDS

DEST="$HOME/Desktop/AI配置"; [ -d "$HOME/Desktop" ] || DEST="$HOME/AI配置"

mkdir -p ~/.codex "$DEST"

echo "预计时间：Clash 先行 3-5 分钟 + 其余并行下载安装 10-15 分钟 + 登录填 Key 5 分钟，合计约 12-25 分钟"

echo "== 第1步：先装 Clash + 填订阅（外网先通，后面下载才顺）=="

echo "正在打开 ClashX Pro 官方下载页，选 ClashX.dmg，拖进应用程序打开"

if command -v open >/dev/null 2>&1; then open "https://github.com/ClashX-Pro/ClashX/releases" || true
elif command -v xdg-open >/dev/null 2>&1; then xdg-open "https://github.com/ClashX-Pro/ClashX/releases" || true
fi

printf "粘贴你的 VPN/Clash 订阅链接（输入隐藏，只写本地，可跳过直接回车）: "

read -rs SUB </dev/tty || SUB=""

echo

if [ -n "$SUB" ]; then
printf '%s\n' "$SUB" > "$DEST/vpn-subscription.txt"
chmod 600 "$DEST/vpn-subscription.txt"
echo "订阅已存本机 $DEST/vpn-subscription.txt（权限600）"
if [ -d "/Applications/ClashX Pro.app" ] && command -v python3 >/dev/null 2>&1; then
ENC="$(printf '%s' "$SUB" | python3 -c 'import sys,urllib.parse;print(urllib.parse.quote(sys.stdin.read(),safe=""))')"
open "clash://install-config?url=$ENC" || echo "自动导入没打开，请在 ClashX Pro 里手动添加托管配置，粘贴订阅文件里的链接"
fi
unset SUB
else
echo "已跳过订阅，之后把订阅链接粘贴到 ClashX Pro 的托管配置里"
fi

printf "Clash 装好、订阅导入、系统代理打开后按回车继续（外网已通直接回车）: "

read -r _ </dev/tty || true

if curl -fsSI --max-time 8 https://github.com >/dev/null 2>&1; then
echo "外网测试：通，继续并行下载其余 App"
else
echo "外网测试：还没通，先检查 Clash 节点和系统代理；脚本继续，下载失败的 App 之后在打开的页面里重试"
fi

echo "== 第2步：同时打开其余官方下载页（并行下载：ChatGPT/ego lite/乖乖AI/Cockpit Tools/Tailscale）=="

echo "Cockpit Tools 在 Releases 里选 Mac 的 .dmg（Apple 芯片选 arm64/aarch64 或 universal）"

for URL in "https://chatgpt.com/download" "https://lite.ego.app/" "https://github.com/fnvtk/guigui-ai-build/releases" "https://github.com/jlcodes99/cockpit-tools/releases" "https://tailscale.com/download/mac"; do
if command -v open >/dev/null 2>&1; then open "$URL" || true
elif command -v xdg-open >/dev/null 2>&1; then xdg-open "$URL" || true
fi
done

echo "== 第3步：下载配置包 + 复制模板（纯文本，约 23KB）=="

TMP="$(mktemp -d)"

curl -fsSL https://github.com/fnvtk/ai-config-pack/archive/refs/heads/main.tar.gz -o "$TMP/pack.tar.gz"

tar -xzf "$TMP/pack.tar.gz" -C "$TMP"

cd "$TMP/ai-config-pack-main"

cp -n config/codex/config.toml ~/.codex/config.toml 2>/dev/null || echo "~/.codex/config.toml 已存在，未覆盖"

cp -n config/codex/AGENTS.md ~/.codex/AGENTS.md 2>/dev/null || true

cp -R config/. "$DEST/" 2>/dev/null || true

echo "== 第4步：Codex CLI（官方脚本）=="

curl -fsSL https://chatgpt.com/codex/install.sh | sh || echo "Codex CLI 安装失败，可改用 npm install -g @openai/codex"

echo "== 第5步：API Key 输入（可跳过直接回车，输入隐藏，只写本地 $DEST/.env）=="

printf "粘贴你的 OPENAI_API_KEY: "

read -rs KEY </dev/tty || KEY=""

echo

if [ -n "$KEY" ]; then
printf 'OPENAI_API_KEY=%s\n' "$KEY" > "$DEST/.env"
chmod 600 "$DEST/.env"
unset KEY
echo "已写入 $DEST/.env（权限600）"
else
echo "已跳过，之后自己填 $DEST/.env"
fi

ELAPSED=$((SECONDS-START))

echo "脚本完成，用时 ${ELAPSED} 秒。剩下：装并行下载的桌面 App、ChatGPT 登录或 codex login、Cockpit Tools 导入 Codex 账号、ego lite 登录常用网站、Tailscale 登录同一账号。"
