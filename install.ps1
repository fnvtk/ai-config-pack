# AI 一键安装 Windows：irm https://raw.githubusercontent.com/fnvtk/ai-config-pack/main/install.ps1 | iex

# 只下载官方安装包/打开官方页/复制模板；API Key 和 VPN 订阅由你粘贴、只写本地，不上传、不写日志

# 预计时间：本脚本约 2-5 分钟；桌面 App 下载安装约 10-20 分钟；登录+填 Key+导入 VPN 订阅约 5 分钟；合计约 15-30 分钟

$ErrorActionPreference = "Continue"

$Start = Get-Date

Write-Host "预计时间：脚本 2-5 分钟 + 桌面 App 下载安装 10-20 分钟 + 登录填 Key/订阅 5 分钟，合计约 15-30 分钟"

$Tmp = Join-Path $env:TEMP "ai-config-pack"

New-Item -ItemType Directory -Force $Tmp | Out-Null

Write-Host "== 1. 下载配置包（纯文本，约 23KB）=="

Invoke-WebRequest "https://github.com/fnvtk/ai-config-pack/archive/refs/heads/main.zip" -OutFile "$Tmp\pack.zip"

Expand-Archive -Force "$Tmp\pack.zip" $Tmp

Set-Location "$Tmp\ai-config-pack-main"

Write-Host "== 2. Codex CLI（官方脚本）=="

try { irm https://chatgpt.com/codex/install.ps1 | iex } catch { Write-Host "失败可改用 npm install -g @openai/codex" }

Write-Host "== 3. 打开官方下载页：ChatGPT/ego lite/乖乖AI/Cockpit Tools/VPN(Clash Verge Rev)/Tailscale =="

Write-Host "Cockpit Tools 选 Windows 的 .msi/.exe；Clash Verge Rev 一般选 x64-setup.exe"

foreach ($Url in @("https://chatgpt.com/download","https://lite.ego.app/","https://github.com/fnvtk/guigui-ai-build/releases","https://github.com/jlcodes99/cockpit-tools/releases","https://github.com/clash-verge-rev/clash-verge-rev/releases","https://tailscale.com/download/windows")) { Start-Process $Url }

Write-Host "== 4. 复制配置模板 =="

$Dest = "$HOME\Desktop\AI配置"

New-Item -ItemType Directory -Force "$HOME\.codex" | Out-Null

New-Item -ItemType Directory -Force $Dest | Out-Null

if (-not (Test-Path "$HOME\.codex\config.toml")) { Copy-Item "config\codex\config.toml" "$HOME\.codex\config.toml" }

Copy-Item -Recurse -Force "config\*" $Dest

Write-Host "== 5. API Key 输入（可跳过直接回车，输入隐藏，只写本地 $Dest\.env）=="

$Secure = Read-Host "粘贴你的 OPENAI_API_KEY" -AsSecureString

$Key = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($Secure))

if ($Key) {
Set-Content -Path "$Dest\.env" -Value "OPENAI_API_KEY=$Key"
$Key = $null
Write-Host "已写入 $Dest\.env"
} else { Write-Host "已跳过，之后自己填 $Dest\.env" }

Write-Host "== 6. VPN 订阅链接输入（可跳过直接回车，输入隐藏，只写本地，绝不上传）=="

$SecureSub = Read-Host "粘贴你的 VPN/Clash 订阅链接" -AsSecureString

$Sub = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($SecureSub))

if ($Sub) {
Set-Content -Path "$Dest\vpn-subscription.txt" -Value $Sub
$Sub = $null
Write-Host "已写入 $Dest\vpn-subscription.txt，装好 Clash Verge Rev 后在订阅页粘贴导入"
} else { Write-Host "已跳过，之后把订阅链接粘贴到 Clash Verge Rev 的订阅页" }

$Elapsed = [int]((Get-Date) - $Start).TotalSeconds

Write-Host "脚本完成，用时 $Elapsed 秒。剩下：装打开的桌面 App（约10-20分钟）、ChatGPT 登录或 codex login、Cockpit Tools 导入 Codex 账号、ego lite 登录常用网站、Tailscale 登录同一账号。"
