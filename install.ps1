# AI 一键安装 Windows：irm https://raw.githubusercontent.com/fnvtk/ai-config-pack/main/install.ps1 | iex

# 工作流：第一步先装 Clash + 填 VPN 订阅，外网通了再并行下载其余 App 和配置

# API Key 和 VPN 订阅由你粘贴、只写本地，不上传、不写日志

# 预计时间：Clash 先行 3-5 分钟；其余 App 并行下载安装 10-15 分钟；登录填 Key 约 5 分钟；合计约 12-25 分钟

$ErrorActionPreference = "Continue"

$Start = Get-Date

$Dest = "$HOME\Desktop\AI配置"

New-Item -ItemType Directory -Force "$HOME\.codex" | Out-Null

New-Item -ItemType Directory -Force $Dest | Out-Null

Write-Host "预计时间：Clash 先行 3-5 分钟 + 其余并行下载安装 10-15 分钟 + 登录填 Key 5 分钟，合计约 12-25 分钟"

Write-Host "== 第1步：先装 Clash + 填订阅（外网先通，后面下载才顺）=="

Write-Host "正在打开 Clash Verge Rev 官方下载页，一般选 x64-setup.exe，装好打开"

Start-Process "https://github.com/clash-verge-rev/clash-verge-rev/releases"

$SecureSub = Read-Host "粘贴你的 VPN/Clash 订阅链接（输入隐藏，只写本地，可跳过直接回车）" -AsSecureString

$Sub = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($SecureSub))

if ($Sub) {
Set-Content -Path "$Dest\vpn-subscription.txt" -Value $Sub
$Sub = $null
Write-Host "订阅已存本机 $Dest\vpn-subscription.txt，在 Clash Verge Rev 订阅页粘贴导入并打开系统代理"
} else { Write-Host "已跳过订阅，之后把订阅链接粘贴到 Clash Verge Rev 的订阅页" }

Read-Host "Clash 装好、订阅导入、系统代理打开后按回车继续（外网已通直接回车）"

try {
Invoke-WebRequest "https://github.com" -Method Head -TimeoutSec 8 | Out-Null
Write-Host "外网测试：通，继续并行下载其余 App"
} catch { Write-Host "外网测试：还没通，先检查 Clash 节点和系统代理；脚本继续，下载失败的 App 之后重试" }

Write-Host "== 第2步：同时打开其余官方下载页（并行下载：ChatGPT/ego lite/乖乖AI/Cockpit Tools/Tailscale）=="

Write-Host "Cockpit Tools 选 Windows 的 .msi/.exe"

foreach ($Url in @("https://chatgpt.com/download","https://lite.ego.app/","https://github.com/fnvtk/guigui-ai-build/releases","https://github.com/jlcodes99/cockpit-tools/releases","https://tailscale.com/download/windows")) { Start-Process $Url }

Write-Host "== 第3步：下载配置包 + 复制模板（纯文本，约 23KB）=="

$Tmp = Join-Path $env:TEMP "ai-config-pack"

New-Item -ItemType Directory -Force $Tmp | Out-Null

Invoke-WebRequest "https://github.com/fnvtk/ai-config-pack/archive/refs/heads/main.zip" -OutFile "$Tmp\pack.zip"

Expand-Archive -Force "$Tmp\pack.zip" $Tmp

Set-Location "$Tmp\ai-config-pack-main"

if (-not (Test-Path "$HOME\.codex\config.toml")) { Copy-Item "config\codex\config.toml" "$HOME\.codex\config.toml" }

Copy-Item -Recurse -Force "config\*" $Dest

Write-Host "== 第4步：Codex CLI（官方脚本）=="

try { irm https://chatgpt.com/codex/install.ps1 | iex } catch { Write-Host "失败可改用 npm install -g @openai/codex" }

Write-Host "== 第5步：API Key 输入（可跳过直接回车，输入隐藏，只写本地 $Dest\.env）=="

$Secure = Read-Host "粘贴你的 OPENAI_API_KEY" -AsSecureString

$Key = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($Secure))

if ($Key) {
Set-Content -Path "$Dest\.env" -Value "OPENAI_API_KEY=$Key"
$Key = $null
Write-Host "已写入 $Dest\.env"
} else { Write-Host "已跳过，之后自己填 $Dest\.env" }

$Elapsed = [int]((Get-Date) - $Start).TotalSeconds

Write-Host "脚本完成，用时 $Elapsed 秒。剩下：装并行下载的桌面 App、ChatGPT 登录或 codex login、Cockpit Tools 导入 Codex 账号、ego lite 登录常用网站、Tailscale 登录同一账号。"
