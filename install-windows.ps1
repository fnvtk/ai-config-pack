# AI 一键配置 Windows 版：只下载官方安装包/打开官方页/复制模板，不写真实凭证
Write-Host "== 1. Codex CLI（官方脚本）=="
try { irm https://chatgpt.com/codex/install.ps1 | iex } catch { Write-Host "失败可改用 npm install -g @openai/codex" }
Write-Host "== 2. 打开官方下载页 =="
Start-Process "https://chatgpt.com/download"
Start-Process "https://lite.ego.app/"
Start-Process "https://github.com/fnvtk/guigui-ai-build/releases"
Write-Host "== 3. 复制配置模板 =="
New-Item -ItemType Directory -Force "$HOME\.codex" | Out-Null
New-Item -ItemType Directory -Force "$HOME\Desktop\AI配置" | Out-Null
if (-not (Test-Path "$HOME\.codex\config.toml")) { Copy-Item "config\codex\config.toml" "$HOME\.codex\config.toml" }
Copy-Item -Recurse -Force "config\*" "$HOME\Desktop\AI配置\"
Write-Host "完成。自己填：ChatGPT登录或 codex login；API Key 填桌面 AI配置/.env.example 改名 .env；乖乖AI 按五岗人设建机器人。"
