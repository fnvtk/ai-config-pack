#!/bin/bash
# AI 一键配置 Mac 版：只下载官方安装包/打开官方页/复制模板，不写真实凭证
set -e
cd "$(dirname "$0")"
echo "== 1. Codex CLI（官方脚本）=="
curl -fsSL https://chatgpt.com/codex/install.sh | sh || echo "Codex CLI 安装失败，可改用 npm install -g @openai/codex"
echo "== 2. 打开官方下载页：ChatGPT桌面版(含Codex)/ego lite/乖乖AI =="
open "https://chatgpt.com/download"
open "https://lite.ego.app/"
open "https://github.com/fnvtk/guigui-ai-build/releases"
echo "== 3. 复制配置模板 =="
mkdir -p ~/.codex ~/Desktop/AI配置
cp -n config/codex/config.toml ~/.codex/config.toml 2>/dev/null || echo "~/.codex/config.toml 已存在，未覆盖"
cp -n config/codex/AGENTS.md ~/.codex/AGENTS.md 2>/dev/null || true
cp -R config/* ~/Desktop/AI配置/ 2>/dev/null || true
echo "完成。自己填：ChatGPT登录或 codex login；API Key 填桌面 AI配置/.env.example 改名 .env；乖乖AI 按五岗人设建机器人。"
