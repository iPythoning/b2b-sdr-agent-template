# B2B SDR Agent Template

<p align="center">
  <a href="https://pulseagent.io/app"><img src="./social-preview.png" alt="PulseAgent — six digital workers for B2B sales" width="100%"></a>
</p>

<!-- bmc:front -->
<p align="center"><a href="https://buymeacoffee.com/dayongfan"><img src="https://img.buymeacoffee.com/button-api/?text=Buy%20me%20a%20coffee&amp;emoji=&amp;slug=dayongfan&amp;button_colour=FFDD00&amp;font_colour=000000&amp;font_family=Cookie&amp;outline_colour=000000&amp;coffee_colour=ffffff" alt="Buy me a coffee"></a></p>
<!-- /bmc:front -->

[![License: MIT + No Claude](https://img.shields.io/badge/license-MIT%20%2B%20No%20Claude-yellow.svg)](LICENSE)
[![GitHub Stars](https://img.shields.io/github/stars/iPythoning/b2b-sdr-agent-template)](https://github.com/iPythoning/b2b-sdr-agent-template/stargazers)
[![GitHub Issues](https://img.shields.io/github/issues/iPythoning/b2b-sdr-agent-template)](https://github.com/iPythoning/b2b-sdr-agent-template/issues)

**An open-source AI sales team for B2B.** Six digital workers — prospecting, research, outreach, qualification, strategy, and closing — that work WhatsApp, email, and Telegram around the clock.

**Run the hosted team at [pulseagent.io/app](https://pulseagent.io/app)** — six workers, live in minutes, from **$49/mo** with a **30-day money-back guarantee**. Or **self-host this repo for free** and keep every byte of customer data on your own server.

<p align="center">
  <a href="https://pulseagent.io/app"><img src="https://img.shields.io/badge/▶_Run_the_hosted_team-pulseagent.io%2Fapp-6366f1?style=for-the-badge" alt="Run the hosted team"></a>
  <a href="#quick-start"><img src="https://img.shields.io/badge/Self--host-5_minutes-111827?style=for-the-badge" alt="Self-host in 5 minutes"></a>
  <a href="./docs/GROKBOT-WHATSAPP-BUSINESS.md"><img src="https://img.shields.io/badge/GrokBot-WhatsApp_Business-000000?style=for-the-badge" alt="GrokBot WhatsApp Business"></a>
</p>

> **New · 2026-12-06** — **Grok 4.7 is a first-class model.** Set `MODEL_PRESET="grok"` in `deploy/config.sh` and the whole SDR stack runs on xAI's `grok-4.7` (500k context, tool calling, image input). Also new: a [GrokBot → WhatsApp Business guide](./docs/GROKBOT-WHATSAPP-BUSINESS.md) with a read-only credential preflight script.

<a href="https://www.producthunt.com/products/b2b-sdr-agent?embed=true&utm_source=badge-b2b-sdr-agent&utm_medium=badge&utm_source=badge-b2b-sdr-agent" target="_blank"><img src="https://ph-files.imgix.net/388786bc-d811-4059-9f0d-40d5fc49d848.png?auto=format&fit=crop&w=80&h=80" alt="PulseAgent B2B SDR Agent Skill - Product Hunt" width="80" height="80" align="left" style="margin-right:12px" /></a>

**Live on Product Hunt** → [PulseAgent B2B SDR Agent Skill](https://www.producthunt.com/products/b2b-sdr-agent?embed=true&utm_source=embed&utm_medium=post_embed) — an upvote means the world to us 🙏

<br clear="left" />

### Hosted or self-hosted?

| | **Hosted — PulseAgent** | **Self-hosted — this repo** |
|---|---|---|
| **Time to first lead** | Minutes | ~5 minutes on a VPS |
| **Team** | Six digital workers, hire individually | One customizable agent |
| **Channels** | WhatsApp, email, unified inbox | WhatsApp, Telegram, email |
| **Human control** | Approval queue + 30-minute takeover | Your own review process |
| **CRM & knowledge** | Built in | Google Sheets / Notion / REST + Markdown KB |
| **Models** | Managed, including Grok | DeepSeek default; Grok, Kimi, or any OpenAI-compatible endpoint |
| **Data** | Managed by PulseAgent | Stays on your server |
| **Cost** | From $49/mo · 30-day money-back | Server + model API costs |
| **Best for** | Teams that want outcomes now | Teams that want full control |

### The six digital workers

| Worker | Role | What they do |
|--------|------|--------------|
| **Leo** | Prospecting Specialist | Mines industry databases, public reports, and social networks for hidden high-value leads |
| **Ava** | Intelligence Research Specialist | Turns raw leads into buyer profiles — org charts, decision-makers, purchase history |
| **Marco** | Global Outreach Specialist | Writes and sends multilingual, culturally-aware email and WhatsApp outreach |
| **Serena** | AI Sales Development Rep | Qualifies inbound 24/7 with BANT, intent scoring, and clean handoffs |
| **Iris** | Market Strategy & Product Intel | Decodes market trends, target-market fit, compliance, and product strategy |
| **Orion** | Deal Closing & Ops Coordinator | Handles CPQ quoting, negotiation, delivery planning, and payment terms |

<p align="center"><sub><b>200+</b> businesses · <b>50,000+</b> leads discovered · <b>12,000+</b> outreach conversations · <b>3,200+</b> qualified opportunities · <b>97.3%</b> response rate</sub></p>

The hosted app also gives you a human approval queue, a unified WhatsApp + email inbox with 30-minute human takeover, CRM, knowledge-base onboarding, workflows, a marketplace, live tool-call visualization, and usage-based credits — so you can audit and intervene at any step.

The same 10-stage SDR workflow is packaged here as plain Markdown + shell. Inspect it, fork it, run it on your own server. No lock-in: the workspace files are yours.

**Runtime-agnostic by design.** Load the same context into OpenClaw, Claude Code, Codex, Cursor, Gemini CLI, Hermes, or your own agent loop with one command: `./scripts/render-agent-context.sh`. [Runtime adapters →](./adapters/README.md)

**🌐 English | [中文](./README.zh-CN.md) | [Español](./README.es.md) | [Français](./README.fr.md) | [العربية](./README.ar.md) | [Português](./README.pt-BR.md) | [日本語](./README.ja.md) | [Русский](./README.ru.md)**

> 📦 **Add-on · 2026-05-22** — **[WhatsApp Legacy Account Onboarding Spec v0.5](./whatsapp-old-account-onboarding/docs/README.md)** *(Path D — Multi-Device fetch)*: lowest-friction history acquisition — customer scans one QR, waits for Multi-Device sync, `bootstrap.sh` pulls .txt files straight from PulseAgent. No backup, no password, no USB. Three-layer architecture (MemOS + sales_playbook + conversation_history), A/B/C/D delivery decision tree, strict auto-onboard gate. [Release notes →](https://github.com/iPythoning/b2b-sdr-agent-template/releases/tag/whatsapp-onboarding-v0.5)

---

## Architecture: 7-Layer Context System

```
┌─────────────────────────────────────────────────┐
│              AI SDR Agent                       │
├─────────────────────────────────────────────────┤
│  IDENTITY.md   → Who am I? Company, role        │
│  SOUL.md       → Personality, values, rules     │
│  AGENTS.md     → Full sales workflow (10 stages)│
│  USER.md       → Owner profile, ICP, scoring    │
│  HEARTBEAT.md  → 14-item pipeline inspection    │
│  MEMORY.md     → 4-layer anti-amnesia protocol  │
│  TOOLS.md      → CRM, channels, integrations    │
├─────────────────────────────────────────────────┤
│  Skills        → Extensible capabilities        │
│  Product KB    → Your product catalog           │
│  Cron Jobs     → 14 automated pipeline checks   │
├─────────────────────────────────────────────────┤
│  Runtime: OpenClaw · Claude Code · Codex ·      │
│  Cursor · Gemini CLI · Hermes · any agent loop  │
└─────────────────────────────────────────────────┘
```

Each layer is a Markdown file you customize for your business. The AI reads all layers on every conversation, giving it deep context about your company, products, and sales strategy.

## Quick Start

### Option A: Any agent runtime (2 minutes)

The workspace is plain Markdown + shell. Render all seven layers, the skill
index, and the product catalog into one bundle, then load it in whichever
runtime you already use:

```bash
git clone https://github.com/iPythoning/b2b-sdr-agent-template.git
cd b2b-sdr-agent-template
./scripts/render-agent-context.sh --check
./scripts/render-agent-context.sh --runtime generic > agent-context.md
```

| Runtime | Load the context as | Guide |
|---------|---------------------|-------|
| **Claude Code** | `CLAUDE.md` + `.claude/skills/` | [claude-code](./adapters/claude-code.md) |
| **Codex CLI** | `AGENTS.md` | [codex](./adapters/codex.md) |
| **Cursor** | `.cursor/rules/b2b-sdr.mdc` | [cursor](./adapters/cursor.md) |
| **Gemini CLI** | `GEMINI.md` | [gemini-cli](./adapters/gemini-cli.md) |
| **OpenClaw** | workspace + native skills | [OpenClaw](./adapters/openclaw.md) |
| **Hermes** | skill install | [hermes](./adapters/hermes.md) |
| **Your own loop** | system prompt | [custom](./adapters/custom.md) |

Full matrix, state layout, and channel options: **[Runtime adapters →](./adapters/README.md)**.

### Option B: OpenClaw (1 Command)

If you already have [OpenClaw](https://openclaw.dev) running:

```bash
clawhub install b2b-sdr-agent
```

> Browse more skills on [ClawHub](https://clawhub.ai) — the AI agent skill marketplace.

Done. The skill installs the full 7-layer context system, delivery-queue, and sdr-humanizer into your workspace. Then customize:

```bash
# Edit the key files for your business
vim ~/.openclaw/workspace/skills/b2b-sdr-agent/references/IDENTITY.md
vim ~/.openclaw/workspace/skills/b2b-sdr-agent/references/USER.md

# Or copy to your main workspace
cp ~/.openclaw/workspace/skills/b2b-sdr-agent/references/*.md ~/.openclaw/workspace/
```

Replace all `{{placeholders}}` with your actual company info, and your AI SDR is live.

### Option C: Hermes Agent (1 Command)

If you use [Hermes Agent](https://github.com/NousResearch/hermes-agent) instead of OpenClaw:

```bash
hermes skills install github:iPythoning/b2b-sdr-hermes-skill
```

Same 10-stage SDR pipeline, adapted for Hermes conventions (native cron, skill config, built-in WhatsApp). Migrating from OpenClaw? Run `hermes claw migrate` first, then install the skill.

→ [**b2b-sdr-hermes-skill repo**](https://github.com/iPythoning/b2b-sdr-hermes-skill)

### Option D: Reference deployment (OpenClaw gateway, 5 minutes)

> This path wires WhatsApp Web, Telegram, email, cron, and ChromaDB on your own VPS through OpenClaw. Other runtimes can skip it and use their adapter guide above.

#### 1. Clone & Configure

```bash
git clone https://github.com/iPythoning/b2b-sdr-agent-template.git
cd b2b-sdr-agent-template

# Edit the 7 workspace files for your business
vim workspace/IDENTITY.md   # Company info, role, pipeline
vim workspace/USER.md       # Your products, ICP, competitors
vim workspace/SOUL.md       # AI personality and rules
```

#### 2. Set Up Deployment Config

```bash
cd deploy
cp config.sh.example config.sh
vim config.sh               # Fill in: server IP, API key, WhatsApp number
```

#### 3. Validate Locally

```bash
cd ..
npm test
```

This checks the template structure, shell scripts, product KB JSON, proforma invoice generation, Chroma memory smoke flow, and generated OpenClaw config before you touch a server.

#### 4. Deploy

```bash
cd deploy
./deploy.sh my-company

# Output:
# ✅ Deploy Complete: my-company
# Gateway:  ws://your-server:18789
# WhatsApp: Enabled
# ChromaDB Memory: Enabled (chromadb + local chroma-memory)
# Skills:   b2b_trade (41 skills)
```

#### 5. Verify Remote Health

```bash
./doctor.sh
```

Doctor checks SSH, Node/npm, OpenClaw CLI, `openclaw.json` permissions, workspace context files, local skills, Gateway service state, Gateway `/health`, and Chroma memory.

That's it. Your AI SDR is live on WhatsApp and ready to sell.

## What It Does

### Full-Pipeline Sales Automation (10 Stages)

| Stage | What the AI Does |
|-------|------------------|
| **1. Lead Capture** | Auto-detect inbound messages (WhatsApp/Telegram/CTWA ads), create CRM records |
| **2. BANT Qualification** | Natural conversation to assess Budget, Authority, Need, Timeline |
| **3. CRM Entry** | Structured data capture — name, company, country, ICP score, product interest |
| **4. Research & Enrichment** | Jina AI web search + company website analysis, 3-layer enrichment pipeline |
| **5. Quotation** | Auto-generate PDF quotes, multi-language, send to owner for approval |
| **6. Negotiation** | Track counter-offers, recommend strategy, escalate when needed |
| **7. Reporting** | Daily 09:00 pipeline reports, 15:00 stalled alerts, weekly summaries |
| **8. Nurture** | Automated follow-ups, industry news, post-sale care, quarterly check-ins |
| **9. Email Outreach** | Personalized cold email sequences (Day 1/3/7/14), auto follow-up |
| **10. Multi-Channel Orchestration** | Cross-channel coordination (WhatsApp + Email + Telegram), auto-switching |

### Automated Scheduling (14 Pipeline Checks)

| Schedule | Task |
|----------|------|
| Every heartbeat | New lead intake, quote tracking, meeting prep, and data-quality checks |
| Every 30 min | Gmail inbox scan for client replies |
| Daily 09:00 | Pipeline report to owner via WhatsApp |
| Daily 10:00 | AI lead discovery (market rotation: Africa/ME/SEA/LatAm) |
| Daily 11:00 | Email follow-up sequence check |
| Daily 15:00 | Stalled lead detection |
| Weekly Wed | Nurture campaign |
| Weekly Fri | Competitor intelligence gathering |
| Weekly Mon | Weekly summary report |
| Daily 12:00 | CRM snapshot to ChromaDB (L4 disaster recovery) |
| Daily 14:00 | Memory health check (Supermemory + ChromaDB stats) |
| Every heartbeat | Microsoft Teams mention/DM scan for sales handoff |
| Every 30 min | WhatsApp 72h window expiry check → auto-switch to Telegram |

### Human-Like Conversations
- Responds in the customer's language (auto-detected)
- Natural message pacing with delivery-queue skill (3-90s delays, message splitting)
- Timezone-aware sending (7 market timezone mappings)
- Cultural adaptation (Middle East, Africa, SEA, LatAm, Europe)
- Never reveals AI identity — presents as your sales consultant

### Dynamic ICP Scoring
- Initial score based on 5 weighted dimensions (purchase volume, product match, region, payment ability, authority)
- **Auto-adjusts** based on interaction: fast reply +1, asks for quote +2, mentions competitor +2, 7d no reply -1
- Hot leads (ICP>=7) auto-flagged, owner notified immediately

### 4-Layer Anti-Amnesia System

AI agents lose context in long conversations and across sessions. Our **4-layer anti-amnesia architecture** ensures your AI SDR never forgets:

```
Message In ──→ L1 MemOS auto-recall (structured memory injection)
    │
    ├──→ L3 ChromaDB per-turn store (customer-isolated, auto-tagged)
    │
    ├──→ L2 Proactive Summary at 65% tokens (haiku compression, zero info loss)
    │
    └──→ L4 CRM Snapshot daily 12:00 (disaster recovery fallback)
```

| Layer | Engine | What It Does |
|-------|--------|-------------|
| **L1: MemOS** | Structured memory | Auto-extracts BANT, commitments, objections every turn. Injects into System Prompt at conversation start. |
| **L2: Proactive Summary** | Token monitoring | Compresses at 65% context usage via haiku-class model. All numbers, quotes, commitments preserved verbatim. |
| **L3: ChromaDB** | Per-turn vector store | Every conversation turn stored with `customer_id` isolation. Auto-tags quotes, commitments, objections. Semantic retrieval across sessions. |
| **L4: CRM Snapshot** | Daily backup | Stores full pipeline state daily to ChromaDB as disaster recovery. If any layer fails, L4 has the data. |

**Result**: Your AI SDR remembers every customer, every quote, every commitment — even after 100+ turns, weeks of silence, or system restarts.

> See **[ANTI-AMNESIA.md](./ANTI-AMNESIA.md)** for the full implementation spec with code, prompts, and deployment guide.

<!-- bmc:middle -->
<p align="center"><a href="https://buymeacoffee.com/dayongfan"><img src="https://img.buymeacoffee.com/button-api/?text=Buy%20me%20a%20coffee&amp;emoji=&amp;slug=dayongfan&amp;button_colour=FFDD00&amp;font_colour=000000&amp;font_family=Cookie&amp;outline_colour=000000&amp;coffee_colour=ffffff" alt="Buy me a coffee"></a></p>
<!-- /bmc:middle -->

## The 7 Layers Explained

| Layer | File | Purpose |
|-------|------|---------|
| **Identity** | `IDENTITY.md` | Company info, role definition, pipeline stages, lead tiering |
| **Soul** | `SOUL.md` | AI personality, communication style, hard rules, growth mindset |
| **Agents** | `AGENTS.md` | 10-stage sales workflow, BANT qualification, multi-channel orchestration |
| **User** | `USER.md` | Owner profile, product lines, ICP scoring, competitors |
| **Heartbeat** | `HEARTBEAT.md` | 14-item automated pipeline inspection + memory health |
| **Memory** | `MEMORY.md` | 4-layer anti-amnesia protocol (MemOS + Summary + ChromaDB + CRM) |
| **Tools** | `TOOLS.md` | CRM commands, channel config, web research, email access |

## Skills

Pre-built capabilities that extend your AI SDR:

| Skill | Description |
|-------|-------------|
| **delivery-queue** | Schedule messages with human-like delays. Drip campaigns, timed follow-ups. |
| **supermemory** | Semantic memory engine. Store research notes, competitor intel, market insights. |
| **chroma-memory** | Per-turn conversation storage with customer isolation, auto-tagging, and CRM snapshots. |
| **telegram-toolkit** | Bot commands, inline keyboards, large file handling, and Telegram-first market strategies. |
| **sdr-humanizer** | Rules for natural conversation — pacing, cultural adaptation, anti-patterns. |
| **lead-discovery** | AI-driven lead discovery. Web search for potential buyers, ICP evaluation, CRM auto-entry. |
| **quotation-generator** | Auto-generate PDF proforma invoices with company letterhead, multi-language support. |
| **graphify** | Knowledge graph engine — map product relationships, customer intelligence, and market research into queryable graphs. Powered by [graphify](https://github.com/safishamsi/graphify). |

### Skill Profiles

Choose a pre-configured skill set based on your needs:

| Profile | Skills | Best For |
|---------|--------|----------|
| `b2b_trade` | 41 skills | B2B sales teams, including exporters (default) |
| `lite` | 16 skills | Getting started, low-volume |
| `social` | 14 skills | Social media-focused sales |
| `full` | 40+ skills | Everything enabled |

## Model Providers

The template ships with **DeepSeek V4 Flash** as the default (1M context, $0.14/$0.28 per 1M tokens) and **DeepSeek V4 Pro** as fallback. Switch the whole stack to **xAI Grok 4.7** with one line:

```bash
# deploy/config.sh
MODEL_PRESET="grok"
GROK_API_KEY="xai-..."
```

Then redeploy. What changes:

| Setting | DeepSeek (default) | Grok preset |
|---------|--------------------|-------------|
| Primary | `deepseek/deepseek-v4-flash` | `xai/grok-4.7` |
| Context | 1M tokens | 500k tokens |
| Price / 1M | $0.14 in · $0.28 out | $2.00 in · $6.00 out |
| Fallback | `deepseek/deepseek-v4-pro` | DeepSeek V4 Pro when `FALLBACK_API_KEY` is set |

Prefer OAuth over an API key? OpenClaw supports SuperGrok / X Premium sign-in on a VPS:

```bash
openclaw models auth login --provider xai --method oauth
openclaw models set xai/grok-4.7
```

Any OpenAI-compatible endpoint works too — edit `PRIMARY_BASE_URL`, `PRIMARY_MODEL_ID`, and `PRIMARY_API_TYPE` directly. For a step-by-step Kimi setup, see [Running on Kimi](./docs/RUNNING-ON-KIMI.md).

## Industry Examples

Ready-to-use configurations for common B2B manufacturing and export verticals:

| Industry | Directory | Highlights |
|----------|-----------|------------|
| **Heavy Vehicles** | `examples/heavy-vehicles/` | Trucks, machinery, fleet sales, African/ME markets |
| **Consumer Electronics** | `examples/electronics/` | OEM/ODM, Amazon sellers, sample-driven sales |
| **Textiles & Garments** | `examples/textiles/` | Sustainable fabrics, GOTS certified, EU/US markets |

To use an example, copy it into your workspace:

```bash
cp examples/heavy-vehicles/IDENTITY.md workspace/IDENTITY.md
cp examples/heavy-vehicles/USER.md workspace/USER.md
# Then customize for your specific business
```

## Product Knowledge Base

Structure your product catalog so the AI can generate accurate quotes:

```
product-kb/
├── catalog.json                    # Product catalog with specs, MOQ, lead times
├── products/
│   └── example-product/info.json   # Detailed product info
└── scripts/
    └── generate-pi.js              # Proforma invoice generator
```

## Control Dashboard

After deployment, your AI SDR comes with a built-in web dashboard:

```
http://YOUR_SERVER_IP:18789/?token=YOUR_GATEWAY_TOKEN
```

The dashboard shows:
- Real-time bot status and WhatsApp connection
- Message history and conversation threads
- Cron job execution status
- Channel health monitoring

The token is auto-generated during deployment and printed in the output. Keep it private — anyone with the URL+token has full access.

> **Security note**: Set `GATEWAY_BIND="loopback"` in config.sh to disable remote dashboard access. Default is `"lan"` (accessible from network).

## WhatsApp Configuration

By default, the AI SDR accepts messages from **all WhatsApp contacts** (`dmPolicy: "open"`). This is the recommended setting for sales agents — you want every potential customer to be able to reach you.

| Setting | Value | Meaning |
|---------|-------|---------|
| `WHATSAPP_DM_POLICY` | `"open"` (default) | Accept DMs from anyone |
| | `"allowlist"` | Only accept from `ADMIN_PHONES` |
| | `"pairing"` | Require pairing code first |
| `WHATSAPP_GROUP_POLICY` | `"allowlist"` (default) | Only respond in whitelisted groups |

To change after deployment, edit `~/.openclaw/openclaw.json` on the server:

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

Then restart: `systemctl --user restart openclaw-gateway`

### Official WhatsApp Business Cloud API

The default channel uses WhatsApp Web (Baileys) through OpenClaw — fine for one operator number. For compliance-sensitive, multi-tenant, or high-volume deployments, use Meta's official Cloud API via the `openclaw-whatsapp-cloud` plugin:

```bash
openclaw plugins install openclaw-whatsapp-cloud
```

It uses the same three credentials as xAI GrokBot's WhatsApp Business connector:

| Credential | Where to find it |
|------------|------------------|
| **WhatsApp Business Account ID** | Meta Business Suite → Settings → Accounts → WhatsApp accounts |
| **Access token** | System-user token with `whatsapp_business_messaging` + `whatsapp_business_management` |
| **Phone number ID** | Meta app → WhatsApp → API Setup (the ID, not the phone number) |

Validate them before connecting anything:

```bash
export WHATSAPP_ACCESS_TOKEN="EAAG..."
export WHATSAPP_BUSINESS_ACCOUNT_ID="123456789012345"
export WHATSAPP_PHONE_NUMBER_ID="987654321098765"
./scripts/whatsapp-business-preflight.sh
```

Full walkthrough, including the GrokBot connector: **[GrokBot → WhatsApp Business](./docs/GROKBOT-WHATSAPP-BUSINESS.md)**.

> 💡 **Keep your sender number alive**: aggressive outreach gets new WhatsApp numbers banned fast. Free toolkit at [PaibaoWork](https://paibaowork.com) （中文） — ban self-check, account warm-up tracker, appeal letter generator, team anti-association check.

## Deployment

### Prerequisites
- A Linux server (Ubuntu 20.04+ recommended)
- Node.js 18+
- An AI model API key — DeepSeek by default; xAI Grok, OpenAI, Anthropic, Google, Kimi, or any OpenAI-compatible endpoint
- WhatsApp Business account (optional but recommended)

### Configuration

All configuration lives in `deploy/config.sh`. Key sections:

```bash
# Server
SERVER_HOST="your-server-ip"

# AI Model
PRIMARY_API_KEY="sk-..."

# Channels
WHATSAPP_ENABLED=true
TELEGRAM_BOT_TOKEN="..."

# CRM
SHEETS_SPREADSHEET_ID="your-google-sheets-id"

# Admin (who can manage the AI)
ADMIN_PHONES="+1234567890"
```

For non-root servers or custom OpenClaw locations, set the remote paths instead of editing deploy scripts:

```bash
SERVER_USER="openclaw"
REMOTE_HOME="/srv/openclaw"
REMOTE_OPENCLAW_HOME="/srv/openclaw/.openclaw"
REMOTE_CONFIG_HOME="/srv/openclaw/.config"
REMOTE_WORKSPACE_DIR="/srv/openclaw/.openclaw/workspace"
```

CI runs `npm test` on every push and pull request to `main`.

### WhatsApp IP Isolation (Multi-Tenant)

When running multiple agents on the same server, each should have a unique exit IP so WhatsApp sees independent devices. This prevents cross-account flagging.

```bash
# After deploying a client, isolate their WhatsApp IP:
./deploy/ip-isolate.sh acme-corp

# Or with a specific SOCKS5 port:
./deploy/ip-isolate.sh acme-corp 40010
```

**How it works:**

```
                  ┌─ wireproxy :40001 → WARP Account A → CF IP-A
                  │    ↑
tenant-a ─────────┘    ALL_PROXY=socks5://host:40001

tenant-b ─────────┐    ALL_PROXY=socks5://host:40002
                  │    ↓
                  └─ wireproxy :40002 → WARP Account B → CF IP-B
```

Each tenant gets:
- A dedicated free [Cloudflare WARP](https://1.1.1.1/) account
- An isolated [wireproxy](https://github.com/pufferffish/wireproxy) instance (~4MB RAM)
- A unique Cloudflare exit IP for all outbound traffic (including WhatsApp)

To auto-enable during deploy, set `IP_ISOLATE=true` in `config.sh`.

### Managed Deployment

Don't want to self-host? **[PulseAgent](https://pulseagent.io/app)** runs the six-worker team for you:

- **Leo, Ava, Marco, Serena, Iris, and Orion** — hire one worker or all six
- Unified WhatsApp + email inbox with **30-minute human takeover**
- Human approval queue, CRM, knowledge base, workflows, and live tool-call view
- From **$49/mo** · **30-day money-back guarantee**

[Get Started →](https://pulseagent.io/app)

## Community

Join the conversation, ask questions, and share your use cases:

- [Discord](https://discord.gg/V3M23TJ3) — Real-time chat with the team
- [Telegram](https://t.me/PACommunitybot) — Community discussions
- [X / Twitter](https://x.com/PulseAgentHQ) — Announcements & updates
- [Product Hunt](https://www.producthunt.com/products/b2b-sdr-agent) — Upvote & reviews

**Learn more:**
- [PulseAgent Blog](https://pulseagent.io/en/blog) — Tutorials, release notes, and case studies
- [Open Source Hub](https://pulseagent.io/en/open-source) — All repos, docs, and ecosystem links
- [ClawHub](https://clawhub.ai) — Browse and install AI agent skills
- [GrokBot → WhatsApp Business](docs/GROKBOT-WHATSAPP-BUSINESS.md) — connector setup, credential preflight, troubleshooting
- [Running on Kimi K2.6](docs/RUNNING-ON-KIMI.md) — LLM setup guide (pitfalls, auth profiles, context budgeting)

## Contributing

Contributions welcome! See our **[Contributing Guide](CONTRIBUTING.md)** for details. Areas where we'd love help:

- **Industry templates**: Add examples for your industry
- **Skills**: Build new capabilities
- **Translations**: Translate workspace templates to other languages
- **Documentation**: Improve guides and tutorials

## License

MIT with an additional No-Claude restriction. See [LICENSE](LICENSE). Versions published before this change remain available under the MIT License.

---

<p align="center">
  Built with ❤️ by <a href="https://pulseagent.io/app">PulseAgent</a><br/>
  <em>Open-source AI sales team for global B2B</em><br/>
  <a href="https://pulseagent.io/app"><strong>Run the hosted team →</strong></a>
</p>

<!-- bmc:end -->
<p align="center"><a href="https://buymeacoffee.com/dayongfan"><img src="https://img.buymeacoffee.com/button-api/?text=Buy%20me%20a%20coffee&amp;emoji=&amp;slug=dayongfan&amp;button_colour=FFDD00&amp;font_colour=000000&amp;font_family=Cookie&amp;outline_colour=000000&amp;coffee_colour=ffffff" alt="Buy me a coffee"></a></p>
<!-- /bmc:end -->
