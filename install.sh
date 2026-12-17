#!/bin/bash
# AI 一键安装 Mac/Linux：curl -fsSL https://raw.githubusercontent.com/fnvtk/ai-config-pack/main/install.sh | bash
# 只下载官方安装包/打开官方页/复制模板；API Key 由你粘贴写入本地 .env，不上传、不写日志
set -e
TMP="$(mktemp -d)"
echo "== 1. 下载配置包 =="
curl -fsSL https://github.com/fnvtk/ai-config-pack/archive/refs/heads/main.tar.gz -o "$TMP/pack.tar.gz"
tar -xzf "$TMP/pack.tar.gz" -C "$TMP"
cd "$TMP/ai-config-pack-main"
echo "== 2. Codex CLI（官方脚本）=="
curl -fsSL https://chatgpt.com/codex/install.sh | sh || echo "Codex CLI 安装失败，可改用 npm install -g @openai/codex"
echo "== 3. 打开官方下载页：ChatGPT桌面版(含Codex)/ego lite/乖乖AI =="
if command -v open >/dev/null 2>&1; then
  open "https://chatgpt.com/download"; open "https://lite.ego.app/"; open "https://github.com/fnvtk/guigui-ai-build/releases"
elif command -v xdg-open >/dev/null 2>&1; then
  xdg-open "https://chatgpt.com/download"; xdg-open "https://lite.ego.app/"; xdg-open "https://github.com/fnvtk/guigui-ai-build/releases"
fi
echo "== 4. 复制配置模板 =="
DEST="$HOME/Desktop/AI配置"; [ -d "$HOME/Desktop" ] || DEST="$HOME/AI配置"
mkdir -p ~/.codex "$DEST"
cp -n config/codex/config.toml ~/.codex/config.toml 2>/dev/null || echo "~/.codex/config.toml 已存在，未覆盖"
cp -n config/codex/AGENTS.md ~/.codex/AGENTS.md 2>/dev/null || true
cp -R config/. "$DEST/" 2>/dev/null || true
echo "== 5. API Key（可跳过直接回车，输入隐藏，只写本地 $DEST/.env）=="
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
echo "完成。ChatGPT登录或 codex login；乖乖AI按五岗人设建机器人；ego lite登录常用网站。"
