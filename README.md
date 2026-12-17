# AI 一键配置包（房视通版）

新电脑一键装好：ChatGPT（含 Codex）、Codex CLI、ego lite 浏览器、乖乖AI，并复制配置模板。
**包里没有任何真实 Key/密码/token**，API 登录由你在新电脑自己填。

## 一键终端安装（推荐）
Mac/Linux 终端粘贴一条：
```bash
curl -fsSL https://raw.githubusercontent.com/fnvtk/ai-config-pack/main/install.sh | bash
```
Windows PowerShell 粘贴一条：
```powershell
irm https://raw.githubusercontent.com/fnvtk/ai-config-pack/main/install.ps1 | iex
```
自动下载配置、装 Codex CLI、打开 ChatGPT/ego lite/乖乖AI 官方下载、复制模板，并提示粘贴你的 API Key 写入本地 `.env`（输入隐藏，不上传 GitHub、不写日志）。

## 用法
- Mac：解压后终端运行 `bash install-mac.sh`
- Windows：右键 PowerShell 运行 `powershell -ExecutionPolicy Bypass -File install-windows.ps1`
- 脚本只做：打开官方下载页/下载官方安装包、复制配置模板到 `~/.codex/` 和桌面 `AI配置/`。不会写入任何凭证。

## 装完自己填
1. ChatGPT/Codex：打开 ChatGPT 桌面版用账号登录（或 Codex CLI 运行 `codex login`）；用 API 登录的把 Key 填进 `config/.env.example` 改名 `.env` 里的 `OPENAI_API_KEY=` 后面。
2. 乖乖AI：打开后按 `config/guaguai/五岗人设规则.md` 建 6 个机器人（房市通+五岗），模型 API Key 在设置里自己填。
3. ego lite：打开浏览器登录常用网站，agent 才能用你的登录态。

## 官方下载链接（2026-12-17 核）
- ChatGPT/Codex 桌面版：https://chatgpt.com/download （Codex 在 ChatGPT 桌面版内）
- Codex CLI：Mac `curl -fsSL https://chatgpt.com/codex/install.sh | sh`；Windows `irm https://chatgpt.com/codex/install.ps1 | iex`；或 `npm install -g @openai/codex`
- ego lite：https://lite.ego.app/ （Mac Apple Silicon/Intel、Windows 版在官网选；仓库 github.com/citrolabs/ego-lite）
- 乖乖AI：https://github.com/fnvtk/guigui-ai-build （最新 release，README 推荐版为准；本机曾有更高版本时不要降级）

## 文件清单
- install-mac.sh / install-windows.ps1 一键脚本
- config/.env.example API 占位符模板
- config/codex/config.toml Codex 配置模板（Luna 推理低等）
- config/codex/AGENTS.md Codex 规则模板
- config/guaguai/五岗人设规则.md 乖乖AI 六机器人人设
- config/ego-lite说明.md
- 下载链接清单.md
