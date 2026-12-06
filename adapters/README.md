# Runtime adapters

This template is not tied to one agent framework. The brain — seven Markdown
layers, eight skills, the product catalog, and the heartbeat — is plain text.
A runtime supplies the model, the channel transport, the scheduler, and the
credentials.

OpenClaw is one adapter, not a dependency. The `deploy/` directory is a
reference gateway for teams that want WhatsApp Web, Telegram, and email wired
up on a VPS; every other runtime can load the same brain from a single file.

## Portable vs runtime-specific

| Part | Where it lives | Portable |
|------|----------------|----------|
| Identity, soul, pipeline, ICP, heartbeat, memory, tools | `workspace/*.md` | ✅ |
| Skills | `skills/*/SKILL.md` | ✅ |
| Product catalog and quote generator | `product-kb/` | ✅ |
| Context bundle (all of the above in one file) | `scripts/render-agent-context.sh` | ✅ |
| Model access and auth | runtime | ❌ |
| WhatsApp / Telegram / email transport | runtime or MCP bridge | ❌ |
| Cron / heartbeat scheduling | runtime or host cron | ❌ |
| Secret storage | runtime | ❌ |

## Supported runtimes

| Runtime | Load the context as | Skills | Scheduling | Channels | Guide |
|---------|---------------------|--------|------------|----------|-------|
| **OpenClaw** | workspace files (native) | native | native cron | WhatsApp, Telegram, email gateway | [openclaw.md](./openclaw.md) |
| **Claude Code** | `CLAUDE.md` + `.claude/skills/` | native skill dirs | host cron + `claude -p` | MCP bridge | [claude-code.md](./claude-code.md) |
| **Codex CLI** | `AGENTS.md` | referenced files | host cron + `codex exec` | MCP bridge | [codex.md](./codex.md) |
| **Cursor** | `.cursor/rules/*.mdc` | referenced files | background agents | tools / MCP | [cursor.md](./cursor.md) |
| **Gemini CLI** | `GEMINI.md` | referenced files | host cron + `gemini -p` | MCP bridge | [gemini-cli.md](./gemini-cli.md) |
| **Hermes Agent** | skill install | native | native cron | built-in WhatsApp | [hermes.md](./hermes.md) |
| **Custom loop** | system prompt | your tool registry | your scheduler | your webhook bridge | [custom.md](./custom.md) |

## Common setup

Render the bundle once, then point your runtime at it:

```bash
git clone https://github.com/iPythoning/b2b-sdr-agent-template.git
cd b2b-sdr-agent-template

./scripts/render-agent-context.sh --check
./scripts/render-agent-context.sh --runtime generic > agent-context.md
```

The bundle expects two paths to be reachable from your working directory. If
you render into a separate agent home, symlink them:

```bash
mkdir -p ~/sdr-agent && cd ~/sdr-agent
TEMPLATE=~/b2b-sdr-agent-template
"$TEMPLATE/scripts/render-agent-context.sh" --runtime generic > agent-context.md
ln -sfn "$TEMPLATE/skills" skills
ln -sfn "$TEMPLATE/product-kb" product-kb
```

Skill scripts keep state under `SDR_HOME` (default `~/.b2b-sdr`). OpenClaw
deployments keep using `OPENCLAW_HOME`; set `SDR_HOME` explicitly when you want
the state somewhere else:

```bash
export SDR_HOME="$HOME/sdr-agent/.state"
```

## Channels

The context bundle does not open a socket. Choose the transport your runtime
supports:

- **OpenClaw reference gateway** — WhatsApp Web (Baileys), Telegram, email;
  see [deploy/](../deploy) and the Cloud API section in the README.
- **Meta WhatsApp Cloud API** — official, template-based, multi-tenant; the
  credential preflight is in
  [`scripts/whatsapp-business-preflight.sh`](../scripts/whatsapp-business-preflight.sh)
  and the hosted [GrokBot connector guide](../docs/GROKBOT-WHATSAPP-BUSINESS.md).
- **MCP server or webhook bridge** — let Claude Code, Codex, Gemini CLI, or a
  custom loop call a messaging service without embedding channel logic in the
  agent. `workspace/TOOLS.md` lists the operations a bridge must expose.

## Adding a runtime

Copy [`custom.md`](./custom.md), describe how to load the bundle, where skills
live, how heartbeat runs, and which transport you recommend. Then add the file
name to the table above and to `scripts/render-agent-context.sh --runtime`.
