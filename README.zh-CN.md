# B2B SDR Agent 模板

<p align="center">
  <a href="https://pulseagent.io/app"><img src="./social-preview.png" alt="PulseAgent — 六人数字销售团队" width="100%"></a>
</p>

**开源的 B2B AI 销售团队。** 六位数字员工 —— 拓客、背调、外联、资格筛选、市场策略、成交运营 —— 7×24 小时在 WhatsApp、邮件和 Telegram 上工作。

**在 [pulseagent.io/app](https://pulseagent.io/app) 直接使用托管团队** —— 六位员工，几分钟上岗，**$49/月起**，**30 天无理由退款**。或者**免费自托管本仓库**，客户数据完整留在你自己的服务器。

<p align="center">
  <a href="https://pulseagent.io/app"><img src="https://img.shields.io/badge/▶_使用托管团队-pulseagent.io%2Fapp-6366f1?style=for-the-badge" alt="使用托管团队"></a>
  <a href="#快速开始"><img src="https://img.shields.io/badge/自托管-5_分钟-111827?style=for-the-badge" alt="5 分钟自托管"></a>
  <a href="./docs/GROKBOT-WHATSAPP-BUSINESS.md"><img src="https://img.shields.io/badge/GrokBot-WhatsApp_Business-000000?style=for-the-badge" alt="GrokBot WhatsApp Business"></a>
</p>

> **新增 · 2026-12-06** — **Grok 4.7 成为一等模型。** 在 `deploy/config.sh` 设置 `MODEL_PRESET="grok"`，整套 SDR 即可运行在 xAI `grok-4.7` 上（50 万上下文、工具调用、图像输入）。同时新增 [GrokBot → WhatsApp Business 指南](./docs/GROKBOT-WHATSAPP-BUSINESS.md)，附带只读凭据预检脚本。

### 托管还是自托管？

| | **托管 — PulseAgent** | **自托管 — 本仓库** |
|---|---|---|
| **首个线索时间** | 几分钟 | VPS 上约 5 分钟 |
| **团队** | 六位数字员工，可按需雇佣 | 一个可深度定制的 Agent |
| **渠道** | WhatsApp、邮件、统一收件箱 | WhatsApp、Telegram、邮件 |
| **人工控制** | 审核队列 + 30 分钟接管 | 你自己的审核流程 |
| **CRM 与知识库** | 内置 | Google Sheets / Notion / REST + Markdown 知识库 |
| **模型** | 托管，含 Grok | 默认 DeepSeek；可切 Grok、Kimi 或任意 OpenAI 兼容端点 |
| **数据** | PulseAgent 托管 | 完整留在你的服务器 |
| **成本** | $49/月起 · 30 天无理由退款 | 服务器 + 模型 API 费用 |
| **适合** | 想立刻拿到结果的团队 | 想完全掌控的团队 |

### 六位数字员工

| 员工 | 角色 | 做什么 |
|------|------|--------|
| **Leo** | 拓客专家 | 从行业数据库、公开报告和社交网络中挖掘隐藏的高价值线索 |
| **Ava** | 情报研究专家 | 把原始线索变成买家画像：组织架构、决策人、采购历史 |
| **Marco** | 全球外联专家 | 撰写并发送多语言、符合文化习惯的邮件与 WhatsApp 外联 |
| **Serena** | AI 销售开发代表 | 7×24 承接海量询盘，用 BANT、意向评分完成资格筛选与交接 |
| **Iris** | 市场策略与产品情报 | 解读市场趋势、目标市场匹配度、合规与产品策略 |
| **Orion** | 成交与运营协调 | CPQ 报价、谈判、交付计划与付款条件 |

<p align="center"><sub><b>200+</b> 家企业 · <b>50,000+</b> 条线索 · <b>12,000+</b> 次外联对话 · <b>3,200+</b> 个合格商机 · <b>97.3%</b> 响应率</sub></p>

托管版还提供人工审核队列、WhatsApp + 邮件统一收件箱与 30 分钟人工接管、CRM、知识库引导、工作流、市场、实时工具调用可视化，以及按量计费的 credits —— 每一步都可审计、可介入。

同一套 10 阶段 SDR 工作流以纯 Markdown + Shell 打包在本仓库：可审查、可 Fork、可部署到自己的服务器，不锁定。

**不绑定任何 Agent 框架。** 同一份上下文可加载到 OpenClaw、Claude Code、Codex、Cursor、Gemini CLI、Hermes，或你自己的 Agent 循环：`./scripts/render-agent-context.sh`。[运行时适配器 →](./adapters/README.md)

**🌐 [English](./README.md) | 中文 | [Español](./README.es.md) | [Français](./README.fr.md) | [العربية](./README.ar.md) | [Português](./README.pt-BR.md) | [日本語](./README.ja.md) | [Русский](./README.ru.md)**

> 📦 **附加模块 · 2026-05-22** — **[WhatsApp 老号接入规范 v0.5](./whatsapp-old-account-onboarding/docs/README.zh-CN.md)** *（Path D — Multi-Device 同步）*：摩擦最小的历史获取路径——客户扫一次 QR，等 Multi-Device 同步，`bootstrap.sh` 直接从 PulseAgent 拉 .txt。无备份、无密码、无 USB。v0.4 备份提取仍是零停机租户的默认。三层架构（MemOS + sales_playbook + conversation_history）、A/B/C/D 交付决策树、严格自动接入闸。[Release 说明 →](https://github.com/iPythoning/b2b-sdr-agent-template/releases/tag/whatsapp-onboarding-v0.5)

---

## 架构：7 层上下文系统

```
┌─────────────────────────────────────────────────┐
│              AI SDR Agent                       │
├─────────────────────────────────────────────────┤
│  IDENTITY.md   → 我是谁？公司、角色                │
│  SOUL.md       → 人格、价值观、底线                │
│  AGENTS.md     → 全链路销售工作流（10 阶段）        │
│  USER.md       → 负责人画像、ICP、评分             │
│  HEARTBEAT.md  → 14 项自动化 Pipeline 巡检        │
│  MEMORY.md     → 4 层反失忆协议                   │
│  TOOLS.md      → CRM、渠道、集成                  │
├─────────────────────────────────────────────────┤
│  Skills        → 可扩展能力                       │
│  产品知识库     → 你的产品目录                      │ 
│  Cron Jobs     → 14 个自动化 Pipeline 检查         │
├─────────────────────────────────────────────────┤
│  运行时：OpenClaw · Claude Code · Codex ·       │
│  Cursor · Gemini CLI · Hermes · 任意 Agent 循环   │
└─────────────────────────────────────────────────┘
```

每一层都是一个 Markdown 文件，按你的业务定制。AI 每次对话都会加载全部 7 层，获得关于你公司、产品和销售策略的深度上下文。

## 快速开始

### 方式 A：任意 Agent 运行时（2 分钟）

工作区就是纯 Markdown + Shell。把 7 层上下文、技能索引和产品目录渲染成一个文件，加载到你正在用的运行时即可：

```bash
git clone https://github.com/iPythoning/b2b-sdr-agent-template.git
cd b2b-sdr-agent-template
./scripts/render-agent-context.sh --check
./scripts/render-agent-context.sh --runtime generic > agent-context.md
```

| 运行时 | 加载方式 | 指南 |
|--------|----------|------|
| **Claude Code** | `CLAUDE.md` + `.claude/skills/` | [claude-code](./adapters/claude-code.md) |
| **Codex CLI** | `AGENTS.md` | [codex](./adapters/codex.md) |
| **Cursor** | `.cursor/rules/b2b-sdr.mdc` | [cursor](./adapters/cursor.md) |
| **Gemini CLI** | `GEMINI.md` | [gemini-cli](./adapters/gemini-cli.md) |
| **OpenClaw** | workspace + 原生 skills | [OpenClaw](./adapters/openclaw.md) |
| **Hermes** | 安装 skill | [hermes](./adapters/hermes.md) |
| **自建循环** | system prompt | [custom](./adapters/custom.md) |

完整矩阵、状态目录与渠道方案：**[运行时适配器 →](./adapters/README.md)**。

### 方式 B：OpenClaw（一条命令）

如果你已经在运行 [OpenClaw](https://openclaw.dev)：

```bash
clawhub install b2b-sdr-agent
```

完成。Skill 会自动安装完整的 7 层上下文系统、delivery-queue 和 sdr-humanizer 到你的 workspace。然后定制：

```bash
# 编辑关键文件
vim ~/.openclaw/workspace/skills/b2b-sdr-agent/references/IDENTITY.md
vim ~/.openclaw/workspace/skills/b2b-sdr-agent/references/USER.md

# 或复制到主 workspace
cp ~/.openclaw/workspace/skills/b2b-sdr-agent/references/*.md ~/.openclaw/workspace/
```

把所有 `{{占位符}}` 替换成你的真实信息，AI SDR 即刻上线。

### 方式 C：参考部署（OpenClaw 网关，5 分钟）

> 这条路径用 OpenClaw 在你的 VPS 上接好 WhatsApp Web、Telegram、邮件、Cron 与 ChromaDB。其他运行时可以跳过，直接看上面的适配器指南。

#### 1. 克隆 & 配置

```bash
git clone https://github.com/iPythoning/b2b-sdr-agent-template.git
cd b2b-sdr-agent-template

# 编辑 7 个 workspace 文件，填入你的业务信息
vim workspace/IDENTITY.md   # 公司信息、角色、Pipeline
vim workspace/USER.md       # 产品、ICP、竞品
vim workspace/SOUL.md       # AI 人格和规则
```

#### 2. 配置部署参数

```bash
cd deploy
cp config.sh.example config.sh
vim config.sh               # 填入：服务器 IP、API Key、WhatsApp 号码
```

#### 3. 本地验收

```bash
cd ..
npm test
```

这会在连接服务器前检查模板结构、Shell 脚本、产品知识库 JSON、形式发票生成、Chroma 记忆 smoke flow，以及生成后的 OpenClaw 配置。

#### 4. 一键部署

```bash
cd deploy
./deploy.sh my-company

# 输出:
# ✅ 部署完成: my-company
# Gateway:  ws://your-server:18789
# WhatsApp: 已启用
# ChromaDB Memory: Enabled (chromadb + local chroma-memory)
# Skills:   b2b_trade (41 个)
```

#### 5. 远端健康检查

```bash
./doctor.sh
```

Doctor 会检查 SSH、Node/npm、OpenClaw CLI、`openclaw.json` 权限、workspace 上下文文件、本地 skills、Gateway 服务状态、Gateway `/health`，以及 Chroma 记忆脚本。

完成。你的 AI SDR 已在 WhatsApp 上线，准备好卖货了。

## 功能概览

### 全链路销售自动化（10 阶段）

| 阶段 | AI 做什么 |
|------|----------|
| **1. 线索获取** | 自动识别入站消息（WhatsApp/Telegram/CTWA 广告），创建 CRM 记录 |
| **2. BANT 筛选** | 通过自然对话评估预算、决策权、需求、时间线 |
| **3. CRM 录入** | 结构化数据采集 — 姓名、公司、国家、ICP 评分、产品意向 |
| **4. 背调 & 充实** | Jina AI 网页搜索 + 公司官网分析，3 层充实管线 |
| **5. 报价** | 自动生成 PDF 报价单，多语言，发给负责人审批 |
| **6. 谈判** | 记录每轮还价，推荐策略，超出授权时升级 |
| **7. 汇报** | 每日 09:00 Pipeline 报表、15:00 停滞预警、周报 |
| **8. 养育** | 自动跟进、行业资讯、售后关怀、季度回访 |
| **9. 邮件开发** | 个性化冷开发信序列（Day 1/3/7/14），自动跟进 |
| **10. 多渠道协同** | 跨渠道协调（WhatsApp + Email + Telegram），自动切换 |

### 自动化定时任务（14 个 Pipeline 检查）

| 时间 | 任务 |
|------|------|
| 每次 heartbeat | 新线索、报价跟踪、会议准备、数据质量检查 |
| 每 30 分钟 | Gmail 收件箱扫描，检查客户回复 |
| 每日 09:00 | Pipeline 报告发送至 WhatsApp |
| 每日 10:00 | AI 主动获客（市场轮换：非洲/中东/东南亚/拉美） |
| 每日 11:00 | 邮件跟进序列检查 |
| 每日 15:00 | 停滞线索检测 |
| 每周三 | 养育活动 |
| 每周五 | 竞品情报收集 |
| 每周一 | 周报汇总 |
| 每日 12:00 | CRM 快照写入 ChromaDB（L4 灾备） |
| 每日 14:00 | 记忆健康检查（Supermemory + ChromaDB stats） |
| 每次 heartbeat | Microsoft Teams 提及/私信检查，支持销售交接 |
| 每 30 分钟 | WhatsApp 72h 窗口过期检查，自动切换 Telegram/Email |

### 拟人化对话
- 自动检测并用客户语言回复
- delivery-queue 技能实现自然消息节奏（3-90 秒延迟，消息拆分）
- 时区感知发送（7 个市场时区映射）
- 文化适配（中东、非洲、东南亚、拉美、欧洲）
- 绝不暴露 AI 身份 — 以你的销售顾问名义沟通

### 动态 ICP 评分
- 初始分基于 5 个加权维度（采购量、产品匹配、区域、支付能力、决策权）
- **根据互动自动调整**：快速回复 +1、索要报价 +2、提及竞品 +2、7 天无回复 -1
- 热线索（ICP>=7）自动标记，立即通知负责人

### 4 层反失忆系统

AI 在长对话和跨会话时会丢失上下文。我们的 **4 层反失忆架构**确保 AI SDR 永不遗忘：

```
消息进入 ──→ L1 MemOS 自动召回（结构化记忆注入）
    │
    ├──→ L3 ChromaDB 逐轮存储（客户隔离，自动标签）
    │
    ├──→ L2 主动摘要：65% token 时压缩（haiku 压缩，零信息丢失）
    │
    └──→ L4 CRM 快照：每日 12:00（灾难恢复兜底）
```

| 层级 | 引擎 | 作用 |
|------|------|------|
| **L1: MemOS** | 结构化记忆 | 每轮提取 BANT、承诺、异议，对话开始时注入 System Prompt |
| **L2: 主动摘要** | Token 监控 | 上下文占用 65% 时通过 haiku 级模型压缩，数字、报价、承诺逐字保留 |
| **L3: ChromaDB** | 逐轮向量存储 | 每轮对话以 `customer_id` 隔离存储，自动标记报价、承诺、异议，支持跨会话语义检索 |
| **L4: CRM 快照** | 每日备份 | 每日 12:00 将完整 Pipeline 状态存入 ChromaDB 作为灾难恢复，任何层失败时 L4 兜底 |

**效果**：AI 业务员记住每个客户、每份报价、每个承诺 — 即使 100+ 轮对话、沉默数周或系统重启后。

> 完整实施规范见 **[ANTI-AMNESIA.md](./ANTI-AMNESIA.md)**，包含代码、Prompt 和部署指南。

## 7 层详解

| 层 | 文件 | 用途 |
|----|------|------|
| **身份层** | `IDENTITY.md` | 公司信息、角色定义、Pipeline 状态、线索分层 |
| **灵魂层** | `SOUL.md` | AI 人格、沟通风格、底线、成长机制 |
| **操作层** | `AGENTS.md` | 10 阶段销售工作流、BANT 筛选、多渠道协同 |
| **用户层** | `USER.md` | 负责人画像、产品线、ICP 评分、竞品 |
| **巡检层** | `HEARTBEAT.md` | 14 项自动 Pipeline 巡检 — 新线索、停滞、数据质量、记忆健康 |
| **记忆层** | `MEMORY.md` | 4 层反失忆协议（MemOS + 主动摘要 + ChromaDB + CRM） |
| **工具层** | `TOOLS.md` | CRM 命令、渠道配置、搜索、邮件 |

## Skills 技能

开箱即用的扩展能力：

| 技能 | 说明 |
|------|------|
| **delivery-queue** | 定时分段发送，模拟真人节奏。支持 drip campaign。 |
| **supermemory** | 语义记忆引擎。自动提取客户洞察，跨会话搜索。 |
| **sdr-humanizer** | 拟人化对话规则 — 节奏、文化适配、反模式。 |
| **lead-discovery** | AI 主动获客。网页搜索潜在买家，ICP 评估，自动录入 CRM。 |
| **chroma-memory** | 逐轮会话存储，客户隔离，自动标签，CRM 快照。 |
| **telegram-toolkit** | Bot 命令、行内键盘、大文件处理、Telegram 优先市场策略。 |
| **quotation-generator** | 自动生成 PDF 形式发票，公司信头，多语言支持。 |

### 技能预设包

| 预设 | 技能数 | 适用场景 |
|------|--------|----------|
| `b2b_trade` | 41 | B2B 销售团队（含外贸，默认） |
| `lite` | 16 | 快速启动、低量级 |
| `social` | 14 | 社媒驱动销售 |
| `full` | 40+ | 全部启用 |

## 模型供应商

模板默认使用 **DeepSeek V4 Flash**（100 万上下文，$0.14/$0.28 每百万 token），**DeepSeek V4 Pro** 作为 fallback。改一行即可把整套栈切到 **xAI Grok 4.7**：

```bash
# deploy/config.sh
MODEL_PRESET="grok"
GROK_API_KEY="xai-..."
```

重新部署后生效：

| 配置 | DeepSeek（默认） | Grok 预设 |
|------|------------------|-----------|
| 主模型 | `deepseek/deepseek-v4-flash` | `xai/grok-4.7` |
| 上下文 | 100 万 token | 50 万 token |
| 价格 / 百万 token | $0.14 输入 · $0.28 输出 | $2.00 输入 · $6.00 输出 |
| Fallback | `deepseek/deepseek-v4-pro` | 设置 `FALLBACK_API_KEY` 时保留 DeepSeek V4 Pro |

不想用 API Key？OpenClaw 支持 SuperGrok / X Premium OAuth，VPS 上也能用：

```bash
openclaw models auth login --provider xai --method oauth
openclaw models set xai/grok-4.7
```

任意 OpenAI 兼容端点也可直接改 `PRIMARY_BASE_URL`、`PRIMARY_MODEL_ID`、`PRIMARY_API_TYPE`。Kimi 的逐步配置见 [Running on Kimi](./docs/RUNNING-ON-KIMI.md)。

## 行业示例

开箱即用的行业配置：

| 行业 | 目录 | 亮点 |
|------|------|------|
| **重型车辆** | `examples/heavy-vehicles/` | 卡车、工程机械、车队销售、非洲/中东市场 |
| **消费电子** | `examples/electronics/` | OEM/ODM、Amazon 卖家、样品驱动 |
| **纺织服装** | `examples/textiles/` | 可持续面料、GOTS 认证、欧美市场 |

使用示例：

```bash
cp examples/heavy-vehicles/IDENTITY.md workspace/IDENTITY.md
cp examples/heavy-vehicles/USER.md workspace/USER.md
# 然后根据你的具体业务定制
```

## 产品知识库

结构化产品目录，让 AI 生成准确的报价：

```
product-kb/
├── catalog.json                    # 产品目录：规格、MOQ、交期
├── products/
│   └── example-product/info.json   # 详细产品信息
└── scripts/
    └── generate-pi.js              # 形式发票生成器
```

## 控制面板

部署后，AI SDR 自带 Web 管理面板：

```
http://YOUR_SERVER_IP:18789/?token=YOUR_GATEWAY_TOKEN
```

面板功能：
- 实时 Bot 状态和 WhatsApp 连接状况
- 消息历史和会话列表
- Cron 任务执行状态
- 渠道健康监控

Token 在部署时自动生成并显示在输出中。请妥善保管 — 拥有 URL+Token 即拥有完全控制权限。

> **安全提示**：在 config.sh 中设置 `GATEWAY_BIND="loopback"` 可禁用远程面板访问。默认值为 `"lan"`（局域网可访问）。

## 部署

### 前置条件
- Linux 服务器（推荐 Ubuntu 20.04+）
- Node.js 18+
- AI 模型 API Key —— 默认 DeepSeek；也可用 xAI Grok、OpenAI、Anthropic、Google、Kimi 或任意 OpenAI 兼容端点
- WhatsApp Business 账号（可选但推荐）

### 配置

所有部署配置都在 `deploy/config.sh`。非 root 服务器或自定义 OpenClaw 路径时，不要改部署脚本，直接配置远端路径：

```bash
SERVER_USER="openclaw"
REMOTE_HOME="/srv/openclaw"
REMOTE_OPENCLAW_HOME="/srv/openclaw/.openclaw"
REMOTE_CONFIG_HOME="/srv/openclaw/.config"
REMOTE_WORKSPACE_DIR="/srv/openclaw/.openclaw/workspace"
```

CI 会在每次 push 和 pull request 到 `main` 时自动运行 `npm test`。

### WhatsApp 配置

默认情况下，AI SDR 接受**所有 WhatsApp 联系人**的消息（`dmPolicy: "open"`）。这是销售代理的推荐设置 — 你希望每个潜在客户都能联系到你。

| 设置 | 值 | 含义 |
|------|---|------|
| `WHATSAPP_DM_POLICY` | `"open"`（默认） | 接受任何人的私信 |
| | `"allowlist"` | 仅接受 `ADMIN_PHONES` 的消息 |
| | `"pairing"` | 需要先配对码 |
| `WHATSAPP_GROUP_POLICY` | `"allowlist"`（默认） | 仅在白名单群组中回复 |

部署后修改，编辑服务器上的 `~/.openclaw/openclaw.json`：

```json
{
  "channels": {
    "whatsapp": {
      "dmPolicy": "open",
      "allowFrom": ["*"]
    }
  }
}
```

然后重启：`systemctl --user restart openclaw-gateway`

### 官方 WhatsApp Business Cloud API

默认渠道使用 OpenClaw 的 WhatsApp Web（Baileys），适合单运营号。合规敏感、多租户或大用量场景，建议改用 Meta 官方 Cloud API（`openclaw-whatsapp-cloud` 插件）：

```bash
openclaw plugins install openclaw-whatsapp-cloud
```

它和 xAI GrokBot 的 WhatsApp Business 连接器使用同样的三项凭据：

| 凭据 | 在哪找 |
|------|--------|
| **WhatsApp Business Account ID** | Meta Business Suite → 设置 → 账户 → WhatsApp 账户 |
| **Access token** | 系统用户 token，需 `whatsapp_business_messaging` + `whatsapp_business_management` |
| **Phone number ID** | Meta 应用 → WhatsApp → API Setup（是 ID，不是手机号） |

连接前先预检：

```bash
export WHATSAPP_ACCESS_TOKEN="EAAG..."
export WHATSAPP_BUSINESS_ACCOUNT_ID="123456789012345"
export WHATSAPP_PHONE_NUMBER_ID="987654321098765"
./scripts/whatsapp-business-preflight.sh
```

完整步骤（含 GrokBot 连接器）：**[GrokBot → WhatsApp Business](./docs/GROKBOT-WHATSAPP-BUSINESS.md)**。

### WhatsApp IP 隔离（多租户）

在同一台服务器上运行多个 Agent 时，每个 Agent 需要唯一的出口 IP，让 WhatsApp 将其识别为独立设备，防止跨账户封号。

```bash
# 部署客户后，隔离其 WhatsApp IP：
./deploy/ip-isolate.sh acme-corp

# 或指定 SOCKS5 端口：
./deploy/ip-isolate.sh acme-corp 40010
```

**原理：**

```
                  ┌─ wireproxy :40001 → WARP Account A → CF IP-A
                  │    ↑
tenant-a ─────────┘    ALL_PROXY=socks5://host:40001

tenant-b ─────────┐    ALL_PROXY=socks5://host:40002
                  │    ↓
                  └─ wireproxy :40002 → WARP Account B → CF IP-B
```

每个租户获得：
- 一个专属免费 [Cloudflare WARP](https://1.1.1.1/) 账户
- 一个隔离的 [wireproxy](https://github.com/pufferffish/wireproxy) 实例（约 4MB 内存）
- 所有出站流量（包括 WhatsApp）使用唯一的 Cloudflare 出口 IP

部署时自动启用：在 `config.sh` 中设置 `IP_ISOLATE=true`。

### 托管部署

不想自己搭？**[PulseAgent](https://pulseagent.io/app)** 直接运行六人数字团队：

- **Leo、Ava、Marco、Serena、Iris、Orion** —— 可按需雇佣一位或全部六位
- WhatsApp + 邮件统一收件箱，支持 **30 分钟人工接管**
- 人工审核队列、CRM、知识库、工作流、实时工具调用可视化
- **$49/月起** · **30 天无理由退款**

[立即体验 →](https://pulseagent.io/app)

## 贡献

欢迎贡献！我们特别需要：

- **行业模板**：为你的行业添加示例
- **Skills**：构建新能力
- **翻译**：将 workspace 模板翻译为其他语言
- **文档**：改善指南和教程

## 许可证

MIT with an additional No-Claude restriction. See [LICENSE](LICENSE). Versions published before this change remain available under the MIT License.

---

<p align="center">
  由 <a href="https://pulseagent.io/app">PulseAgent</a> 用心打造<br/>
  <em>面向全球 B2B 的开源 AI 销售团队</em><br/>
  <a href="https://pulseagent.io/app"><strong>使用托管团队 →</strong></a>
</p>
