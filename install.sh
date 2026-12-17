#!/bin/bash

# AI 一键安装 Mac/Linux：curl -fsSL https://raw.githubusercontent.com/fnvtk/ai-config-pack/main/install.sh | bash

# 只下载官方安装包/打开官方页/复制模板；API Key 和 VPN 订阅由你粘贴、只写本地，不上传、不写日志

# 预计时间：本脚本约 2-5 分钟；打开的桌面 App 下载安装约 10-20 分钟；登录+填 Key+导入 VPN 订阅约 5 分钟；合计约 15-30 分钟（网速慢更久）

set -e

START=$SECONDS

echo "预计时间：脚本 2-5 分钟 + 桌面 App 下载安装 10-20 分钟 + 登录填 Key/订阅 5 分钟，合计约 15-30 分钟"

TMP="$(mktemp -d)"

echo "== 1. 下载配置包（纯文本，约 23KB）=="

curl -fsSL https://github.com/fnvtk/ai-config-pack/archive/refs/heads/main.tar.gz -o "$TMP/pack.tar.gz"

tar -xzf "$TMP/pack.tar.gz" -C "$TMP"

cd "$TMP/ai-config-pack-main"

echo "== 2. Codex CLI（官方脚本）=="

curl -fsSL https://chatgpt.com/codex/install.sh | sh || echo "Codex CLI 安装失败，可改用 npm install -g @openai/codex"

echo "== 3. 打开官方下载页：ChatGPT桌面版(含Codex)/ego lite/乖乖AI/Cockpit Tools/VPN(ClashX Pro)/Tailscale =="

echo "Cockpit Tools 在 Releases 里选 Mac 的 .dmg（Apple 芯片选 arm64/aarch64 或 universal）；ClashX Pro 选 ClashX.dmg"

for URL in "https://chatgpt.com/download" "https://lite.ego.app/" "https://github.com/fnvtk/guigui-ai-build/releases" "https://github.com/jlcodes99/cockpit-tools/releases" "https://github.com/ClashX-Pro/ClashX/releases" "https://tailscale.com/download/mac"; do
if command -v open >/dev/null 2>&1; then open "$URL" || true
elif command -v xdg-open >/dev/null 2>&1; then xdg-open "$URL" || true
fi
done

echo "== 4. 复制配置模板 =="

DEST="$HOME/Desktop/AI配置"; [ -d "$HOME/Desktop" ] || DEST="$HOME/AI配置"

mkdir -p ~/.codex "$DEST"

cp -n config/codex/config.toml ~/.codex/config.toml 2>/dev/null || echo "~/.codex/config.toml 已存在，未覆盖"

cp -n config/codex/AGENTS.md ~/.codex/AGENTS.md 2>/dev/null || true

cp -R config/. "$DEST/" 2>/dev/null || true

echo "== 5. API Key 输入（可跳过直接回车，输入隐藏，只写本地 $DEST/.env）=="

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

echo "== 6. VPN 订阅链接输入（可跳过直接回车，输入隐藏，只写本地，绝不上传）=="

printf "粘贴你的 VPN/Clash 订阅链接: "

read -rs SUB </dev/tty || SUB=""

echo

if [ -n "$SUB" ]; then
printf '%s\n' "$SUB" > "$DEST/vpn-subscription.txt"
chmod 600 "$DEST/vpn-subscription.txt"
echo "已写入 $DEST/vpn-subscription.txt（权限600）"
if [ -d "/Applications/ClashX Pro.app" ] && command -v python3 >/dev/null 2>&1; then
ENC="$(printf '%s' "$SUB" | python3 -c 'import sys,urllib.parse;print(urllib.parse.quote(sys.stdin.read(),safe=""))')"
open "clash://install-config?url=$ENC" || echo "自动导入没打开，请在 ClashX Pro 里手动添加托管配置，链接在 $DEST/vpn-subscription.txt"
else
echo "装好 ClashX Pro 后，在里面添加托管配置，粘贴 $DEST/vpn-subscription.txt 里的链接"
fi
unset SUB
else
echo "已跳过，之后把订阅链接粘贴到 ClashX Pro 的托管配置里"
fi

ELAPSED=$((SECONDS-START))

echo "脚本完成，用时 ${ELAPSED} 秒。剩下：装打开的桌面 App（约10-20分钟）、ChatGPT 登录或 codex login、Cockpit Tools 导入 Codex 账号、ego lite 登录常用网站、Tailscale 登录同一账号。"
