# AI 一键配置包（房市通版）

新电脑一键装好：ChatGPT（含 Codex）、Codex CLI、ego lite 浏览器、乖乖AI、Cockpit Tools、VPN 客户端（Mac ClashX Pro / Windows Clash Verge Rev）、Tailscale，并复制配置模板。

**包里没有任何真实 Key/密码/token/订阅链接**，Key 和 VPN 订阅在新电脑安装时粘贴输入，只存本机。

本包只放纯文本（约 23KB），不放大安装包；所有 App 走官方下载，装到的是最新版。

## 预计时间

| 步骤 | 时间 |
|---|---|
| 第1步 Clash 先行（装 Clash、填订阅、开系统代理、外网测试） | 3-5 分钟 |
| 第2步起并行下载其余 App（ChatGPT/ego lite/乖乖AI/Cockpit Tools/Tailscale）+ 配置模板 + Codex CLI | 10-15 分钟 |
| 登录 + 填 API Key | 约 5 分钟 |
| **合计** | **约 12-25 分钟**（网速慢更久；脚本结束会报实际用时） |

## 一键终端安装（推荐）

Mac/Linux 终端粘贴一条：

```bash
curl -fsSL https://raw.githubusercontent.com/fnvtk/ai-config-pack/main/install.sh | bash
```

Windows PowerShell 粘贴一条：

```powershell
irm https://raw.githubusercontent.com/fnvtk/ai-config-pack/main/install.ps1 | iex
```

工作流：**第一步先装 Clash 并粘贴 VPN 订阅、打开系统代理，脚本测外网通了，再同时打开 ChatGPT/ego lite/乖乖AI/Cockpit Tools/Tailscale 官方下载并行下载**，同时复制配置模板、装 Codex CLI，最后提示粘贴 API Key。Key 和订阅输入隐藏，只写本地桌面 `AI配置/.env` 和 `AI配置/vpn-subscription.txt`，不上传、不写日志。

## 用法

- Mac：解压后终端运行 `bash install-mac.sh`

- Windows：右键 PowerShell 运行 `powershell -ExecutionPolicy Bypass -File install-windows.ps1`

- 脚本只做：打开官方下载页、复制配置模板到 `~/.codex/` 和桌面 `AI配置/`、把你粘贴的 Key/订阅写到本地。不会把任何凭证上传。

## 装完自己填

1. ChatGPT/Codex：打开 ChatGPT 桌面版用账号登录（或 Codex CLI 运行 `codex login`）；用 API 登录的在脚本第 5 步粘贴 Key，或填进桌面 `AI配置/.env`。

2. Cockpit Tools：打开后导入 Codex 账号；它管账号切换和本地端口，须保持运行，重启后端口变了要把 `~/.codex/config.toml` 的 `base_url` 端口对齐。

3. VPN：脚本第 1 步先粘贴订阅链接；Mac 已装 ClashX Pro 会尝试自动导入，没导入就手动添加托管配置粘贴。Windows 在 Clash Verge Rev 订阅页粘贴导入。详见 `config/vpn说明.md`。

4. Tailscale：装完登录同一账号。

5. 乖乖AI：打开后按 `config/guaguai/五岗人设规则.md` 建 6 个机器人（房市通+五岗），模型 API Key 在设置里自己填。

6. ego lite：打开浏览器登录常用网站，agent 才能用你的登录态。

## 官方下载链接（2026-12-17 核）

见《下载链接清单.md》。要点：Cockpit Tools 只从官方 GitHub `jlcodes99/cockpit-tools` 的 Releases 下（它会接触账号登录信息，别用别人转发的包）；VPN 客户端只从官方仓库下。

## 两边同步（GitHub + 本地 Gitea）

同一份文本同时传 GitHub 和本地 Gitea（gitea.quwanzhi.com）：在本仓库目录跑 `bash sync-both.sh`。

第一次先按脚本提示加 Gitea 远程（账号换成你自己的），之后每次改完跑一条，两边一起推。

## 文件清单

- install.sh / install.ps1 在线一键脚本（curl / irm 那条）

- install-mac.sh / install-windows.ps1 本地一键脚本

- sync-both.sh GitHub + Gitea 同时推送

- config/.env.example API 占位符模板

- config/codex/config.toml Codex 配置模板

- config/codex/AGENTS.md Codex 规则模板

- config/guaguai/五岗人设规则.md 乖乖AI 六机器人人设

- config/ego-lite说明.md

- config/vpn说明.md VPN 订阅导入与红线

- 下载链接清单.md
