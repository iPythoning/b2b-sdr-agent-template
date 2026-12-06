# Codex CLI adapter

Codex reads `AGENTS.md` from the working directory. Render the bundle there and
Codex picks up the full SDR context on every run.

## 1. Create an agent home

```bash
mkdir -p ~/sdr-agent && cd ~/sdr-agent
TEMPLATE=~/b2b-sdr-agent-template

"$TEMPLATE/scripts/render-agent-context.sh" --runtime codex > AGENTS.md
ln -sfn "$TEMPLATE/skills" skills
ln -sfn "$TEMPLATE/product-kb" product-kb
```

Do not overwrite the template repo's own `AGENTS.md`; it is the collaboration
guide for contributors.

## 2. Run

```bash
cd ~/sdr-agent
codex
```

Headless one-off:

```bash
codex exec "Qualify this inbound message and draft the next reply: ..."
```

## 3. Heartbeat

```cron
0 9 * * * cd $HOME/sdr-agent && codex exec "Run the HEARTBEAT.md checks. Report only if action is needed; otherwise answer HEARTBEAT_OK." >> .state/heartbeat.log 2>&1
```

```bash
export SDR_HOME="$HOME/sdr-agent/.state"
```

## 4. Channels

Codex connects to messaging through MCP servers or a small webhook bridge, the
same way as Claude Code. A bridge receives inbound WhatsApp/email events, calls
`codex exec` with the customer turn, and sends the answer back. The tool
contract the agent expects is documented in
[`workspace/TOOLS.md`](../workspace/TOOLS.md).

## 5. Model choice

Codex CLI is normally used with OpenAI models. If you want Grok, DeepSeek, or
another provider, use an OpenAI-compatible base URL and point Codex at it, or
run the same bundle through [custom.md](./custom.md) with your preferred SDK.

For a self-hosted WhatsApp gateway with model presets already wired, see
[openclaw.md](./openclaw.md).
