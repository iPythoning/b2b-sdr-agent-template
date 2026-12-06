# OpenClaw adapter

OpenClaw is the reference gateway: it supplies WhatsApp Web (Baileys),
Telegram, email, built-in cron, and native `SKILL.md` loading. Nothing in the
workspace requires it, but it is the fastest path to a 24/7 multi-channel SDR.

## Fast path (existing OpenClaw install)

```bash
clawhub install b2b-sdr-agent
```

Then edit the identity and owner profile:

```bash
vim ~/.openclaw/workspace/skills/b2b-sdr-agent/references/IDENTITY.md
vim ~/.openclaw/workspace/skills/b2b-sdr-agent/references/USER.md
cp ~/.openclaw/workspace/skills/b2b-sdr-agent/references/*.md ~/.openclaw/workspace/
```

## Full deployment (new VPS)

```bash
cp deploy/config.sh.example deploy/config.sh
vim deploy/config.sh          # server, model key, WhatsApp, channels
./deploy/deploy.sh my-company
./deploy/doctor.sh
```

Model presets: `MODEL_PRESET="deepseek"` (default) or `"grok"` for
`xai/grok-4.7`; any OpenAI-compatible endpoint works through
`PRIMARY_BASE_URL` / `PRIMARY_MODEL_ID` / `PRIMARY_API_TYPE`.

## What OpenClaw provides

| Capability | How |
|------------|-----|
| Context layers | `workspace/*.md`, read on every turn |
| Skills | `skills/*/SKILL.md`, native discovery |
| Heartbeat | OpenClaw cron from `deploy/generate-config.sh` |
| WhatsApp | Baileys gateway, or `openclaw-whatsapp-cloud` for the official API |
| Telegram / email | bundled channel plugins |
| Multi-tenant IP isolation | `deploy/ip-isolate.sh` (Cloudflare WARP per tenant) |

Operator notes for the OpenClaw tool layer live in
[`workspace/TOOLS.md`](../workspace/TOOLS.md). The GrokBot → WhatsApp Business
connector guide is at
[`docs/GROKBOT-WHATSAPP-BUSINESS.md`](../docs/GROKBOT-WHATSAPP-BUSINESS.md).

## When to choose something else

Use Claude Code, Codex, or a custom loop when you already run the SDR as a
coding agent or a service, and connect WhatsApp through MCP or the Cloud API.
Use Hermes if you prefer its native cron and WhatsApp integration.
