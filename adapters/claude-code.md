# Claude Code adapter

Claude Code can run the SDR as a long-lived project agent. It reads project
instructions from `CLAUDE.md` and discovers skills under
`.claude/skills/<name>/SKILL.md`.

## 1. Create an agent home

Keep the template checkout separate so its own `CLAUDE.md` collaboration pointer
is not overwritten:

```bash
mkdir -p ~/sdr-agent && cd ~/sdr-agent
TEMPLATE=~/b2b-sdr-agent-template

"$TEMPLATE/scripts/render-agent-context.sh" --runtime claude-code > CLAUDE.md
ln -sfn "$TEMPLATE/skills" skills
ln -sfn "$TEMPLATE/product-kb" product-kb

mkdir -p .claude/skills
for d in "$TEMPLATE"/skills/*/; do
  ln -sfn "$d" ".claude/skills/$(basename "$d")"
done
```

## 2. Start the agent

```bash
cd ~/sdr-agent
claude
```

One-off prompt without a project file:

```bash
claude --append-system-prompt "$("$TEMPLATE/scripts/render-agent-context.sh")" \
  "Draft a BANT follow-up for the lead in product-kb/catalog.json"
```

## 3. Heartbeat on a schedule

Claude Code has no built-in cron. Run the heartbeat headlessly from host cron or
a systemd timer:

```cron
0 9 * * * cd $HOME/sdr-agent && claude -p "Run the HEARTBEAT.md checks. Report only if action is needed; otherwise answer HEARTBEAT_OK." >> .state/heartbeat.log 2>&1
```

Set `SDR_HOME` so the skill scripts write state next to the agent home:

```bash
export SDR_HOME="$HOME/sdr-agent/.state"
```

## 4. Channels

Claude Code does not ship a WhatsApp transport. Recommended paths:

- **MCP server** for Meta WhatsApp Cloud API, Telegram, or email; expose send,
  template, and history tools, then let the agent call them.
- **Webhook bridge** that receives inbound messages, calls `claude -p` with the
  customer turn, and sends the reply back through the provider.
- **PulseAgent** if you want the hosted six-worker team instead of wiring
  transport yourself.

`workspace/TOOLS.md` describes the channel operations the agent expects; map
them to MCP tool names in your bridge.

## 5. What stays the same

The 10-stage pipeline, BANT/ICP scoring, memory protocol, humanizer rules, and
product catalog are identical to every other runtime. Only model access,
scheduling, and transport differ.
