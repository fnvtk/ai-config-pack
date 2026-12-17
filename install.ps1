# AI 一键安装 Windows：irm https://raw.githubusercontent.com/fnvtk/ai-config-pack/main/install.ps1 | iex
# 只下载官方安装包/打开官方页/复制模板；API Key 由你粘贴写入本地 .env，不上传、不写日志
$ErrorActionPreference = "Continue"
$Tmp = Join-Path $env:TEMP "ai-config-pack"
New-Item -ItemType Directory -Force $Tmp | Out-Null
Write-Host "== 1. 下载配置包 =="
Invoke-WebRequest "https://github.com/fnvtk/ai-config-pack/archive/refs/heads/main.zip" -OutFile "$Tmp\pack.zip"
Expand-Archive -Force "$Tmp\pack.zip" $Tmp
Set-Location "$Tmp\ai-config-pack-main"
Write-Host "== 2. Codex CLI（官方脚本）=="
try { irm https://chatgpt.com/codex/install.ps1 | iex } catch { Write-Host "失败可改用 npm install -g @openai/codex" }
Write-Host "== 3. 打开官方下载页 =="
Start-Process "https://chatgpt.com/download"
Start-Process "https://lite.ego.app/"
Start-Process "https://github.com/fnvtk/guigui-ai-build/releases"
Write-Host "== 4. 复制配置模板 =="
$Dest = "$HOME\Desktop\AI配置"
New-Item -ItemType Directory -Force "$HOME\.codex" | Out-Null
New-Item -ItemType Directory -Force $Dest | Out-Null
if (-not (Test-Path "$HOME\.codex\config.toml")) { Copy-Item "config\codex\config.toml" "$HOME\.codex\config.toml" }
Copy-Item -Recurse -Force "config\*" $Dest
Write-Host "== 5. API Key（可跳过直接回车，输入隐藏，只写本地 $Dest\.env）=="
$Secure = Read-Host "粘贴你的 OPENAI_API_KEY" -AsSecureString
$Key = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($Secure))
if ($Key) {
  Set-Content -Path "$Dest\.env" -Value "OPENAI_API_KEY=$Key" -Encoding ascii
  $Key = $null
  Write-Host "已写入 $Dest\.env"
} else { Write-Host "已跳过，之后自己填 $Dest\.env" }
Write-Host "完成。ChatGPT登录或 codex login；乖乖AI按五岗人设建机器人；ego lite登录常用网站。"
