# 交接状态 · HANDOFF（b2b-sdr-agent-template）

> 任何 agent 开始工作前**必读**，结束工作前**必更新**。
> 本文件是当前任务状态的唯一权威来源；历史决策看 docs/adr/，历史变更看 git log。

## 项目速览

- 路径：`~/_projects_by_logic/b2b-sdr-agent-template`
- 技术栈：Node.js
- 远程：https://github.com/iPythoning/b2b-sdr-agent-template.git
- 当前分支：`main`
- 最后活动：2026-12-06

## 仓库速览（自动提取，供冷启动）






> 以下内容由 `agents-enrich-handoff.py` 从**本仓库文件**自动提取，只含事实，不含推测。
> 「当前目标 / 下一步」仍需人工填写——脚本无法知道你这轮要做什么。

### 这是什么

**We're live on Product Hunt!** → [PulseAgent B2B SDR Agent Skill](https://www.producthunt.com/products/b2b-sdr-agent?embed=true&utm_source=embed&utm_medium=post_embed) — Open-source AI SDR for WhatsApp, Email & Telegram. An upvote means the world to us 🙏

（package.json 描述：Open-source B2B AI SDR template for OpenClaw deployments.）

### 常用命令（来自 package.json / Makefile）

`npm test`

### 构建与部署设施

- CI workflow：`validate.yml`（Validate Template）

### 本仓库其他文档（接手时值得先扫一眼）

`docs/RUNNING-ON-KIMI.md`

### 目录与文件构成

顶层：`AGENTS.md`、`ANTI-AMNESIA.md`、`CHANGELOG.md`、`CHANGELOG.md.local`、`CLAUDE.md`、`CONTRIBUTING.md`、`GEMINI.md`、`LICENSE`、`README.ar.md`、`README.es.md`、`README.fr.md`、`README.ja.md`、`README.md`、`README.pt-BR.md`、`README.ru.md`、`README.zh-CN.md`　…

主要文件类型：`.md` × 74、`.json` × 65、`.sh` × 10、`.py` × 8、`.mjs` × 3、`.yml` × 2

## 如何验证（基线，动手前先跑一次）

- 测试：`npm test`

## 当前目标

> ⚠️ **待人工确认**：下次接手的 agent 请与用户确认本轮目标与验收标准后填写，不要凭猜测动手。

## 已完成（最近 10 次提交 · 自动生成于 2026-08-01）

- `4bc6bf078b` chore: add git-cliff changelog generation（2026-07-31）
- `22d0e447aa` fix: 13 篇微信队列草稿的相对链接改绝对 URL（draft/add 45166 invalid content 根因，二分定位确认）（2026-06-10）
- `deacd9858a` chore(sync): v2026.6.5 README announcement + blog published（2026-06-10）
- `38d9f8c1cf` chore(sync): no new release — wechat queue drain 20→13 (run #27)（2026-06-10）
- `b4b646f130` chore(sync): 2026-06-10 run — no new release, wechat queue 20 (403 persists)（2026-06-10）
- `8c4dbd65a2` chore(sync): no new release 2026-06-09 run8 + wechat queue update（2026-06-09）
- `a97093e8f7` chore(sync): no new release v2026.6.5 + wechat queue update (run 7)（2026-06-09）
- `723b36ee19` chore(sync): release v2026.6.5 + wechat queue update（2026-06-09）
- `e169d46d67` chore(sync): wechat queue drain run #25 — 19/19 still 403, no new release（2026-06-09）
- `40806abf20` chore(sync): 2026-06-09 run 6 — no new stable release, wechat queue 19→19（2026-06-09）

## 进行中 / 未提交改动（自动生成于 2026-08-01）

- 无未提交改动（工作区干净）

## 已知坑 / 注意事项

> 从跨会话记忆迁入。**凭据只写位置不写值。**

### ⚙️ 两种交付架构

**Container-per-Tenant（商业级，推荐）**：每租户 = 独立容器 + 独立 Gateway + 独立 API Key + 独立 WhatsApp 代理 IP。
- 隔离维度：进程 / 数据 / API Key / WhatsApp IP / 资源（768MB + 0.5 CPU）
- 容量：8GB VPS → 8-10 租户；16GB → 18-22 租户
- 端口约定：Gateway = `18800+N`，Proxy = `18900+N`

**单租户模式**：1 服务器 = 1 客户，systemd 部署，`deploy.sh` 仍支持。

### ⚠️ 47 上的 openclaw 与业务容器是两回事

47 上 openclaw 是**裸跑**的（npm 全局包 `/usr/lib/node_modules/openclaw` + systemd user service `openclaw-gateway.service`），Gateway **仅监听 `127.0.0.1:18789`**，不对外。

- 大量 crontab 任务依赖这个本地 gateway（memory-agent、astock-hunter、evomap、weekly_cleanup 等）—— **升级前先确认这些任务的影响**。
- 47 同时跑 portal / PA / bots 的 Docker 业务容器，**openclaw 与它们无依赖，可独立升级**。
- 升级：`npm install -g openclaw@latest` → `systemctl --user restart openclaw-gateway`。
- Gateway token 在服务器上，不落文档。

### ⚠️ 客户 VPS 供应商坑

advinservers / lisahost 这类小供应商**续费到账不会自动恢复被停的 VM**，必须登控制台手动 Start。续费后要验证机器真的起来了，别以为付了钱就好了。

## 下一步

（待补充）

## 最近交接记录

| 日期 | 操作者 | 摘要 |
|---|---|---|
| 2026-08-01 | agents-handoff.sh | 初始化交接状态（含真实 git 基线）|

## 2026-10-26 · Node 24 升版

- `.node-version` Node 22→24；CI 的 `node-version` 改为 `node-version-file: .node-version`。
- `npm test` 全通过（Node 24.21.0）；gitserver gate.cmd=npm test 已生效。
- GitHub 账号停用（403 suspended），真源改自建 `pulse:/srv/git/b2b-sdr-agent-template.git`，本提交已推送。

## 2026-10-26 · GitHub Actions 退役

- `.github/workflows/validate.yml` 移到 `ops/legacy/github-workflows/`；`scripts/validate-template.sh` 的必检清单同步改路径。
- 本地门禁仍是 `npm test`（harness 与 gitserver pre-receive 同一入口）。

## 2026-12-06 · Grok 模型预设 + GrokBot WhatsApp Business + README 增长改版

- `deploy/config.sh.example` 新增 `MODEL_PRESET="grok"`（xAI `grok-4.7`，`https://api.x.ai/v1`，`openai-completions`）；预设解析放在文件末尾，deploy/doctor/generate-config 共用同一组值。
- 新增 `docs/GROKBOT-WHATSAPP-BUSINESS.md`（WABA ID / access token / phone number ID、system-user scopes、24h 窗口、排错表）与 `scripts/whatsapp-business-preflight.sh`（只读校验，token 走 0600 临时 header 文件，不进 URL/argv）。
- `README.md` / `README.zh-CN.md` 改为「托管六人团队 → pulseagent.io/app + 自托管」双路径，补六位数字员工、200+ 企业等指标、Grok 预设与 Cloud API 段落。
- `workspace/TOOLS.md` 更新 xAI provider 配置与 Grok OAuth/API key 说明。
- 验证：`npm test` 9/9 通过（含新增 Grok preset generation 检查）。
- 未提交：`CHANGELOG.md` 原有改动未纳入本任务；下一步显式 add 本任务文件后提交并推送 `github-archive main`。

## 2026-12-06 · 运行时无关：适配器层 + 可移植上下文包

- 新增 `scripts/render-agent-context.sh`：把 7 层 workspace、技能索引、产品目录渲染成单个上下文包，`--runtime`/`--out`/`--check` 三个参数，任意 Agent 运行时可直接加载。
- 新增 `adapters/`：OpenClaw、Claude Code、Codex、Cursor、Gemini CLI、Hermes、自建循环各一份加载指南；OpenClaw 降级为参考部署，不再是唯一入口。
- 中英文 README 快速开始改为「方式 A 任意运行时 → B OpenClaw → C Hermes → D 参考部署」，架构图运行时层改为多运行时；`SKILL.md`、`package.json`、`install.sh` 去掉 OpenClaw 单一依赖表述。
- 其他语言 README 首段同步改为运行时无关表述，保留 OpenClaw 作为可选运行时链接。
- 技能脚本新增 `SDR_HOME`（回退 `OPENCLAW_HOME`，默认 `~/.b2b-sdr`），非 OpenClaw 运行时有独立状态目录。
- 验证：`npm test` 10/10 通过（新增 Portable agent context bundle 检查）。ADR：`docs/adr/0001-runtime-agnostic-adapters.md`。
