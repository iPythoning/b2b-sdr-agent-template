# Gemini CLI adapter

Gemini CLI reads `GEMINI.md` from the project root. Render the bundle there and
keep the skills and catalog reachable.

## 1. Create an agent home

```bash
mkdir -p ~/sdr-agent && cd ~/sdr-agent
TEMPLATE=~/b2b-sdr-agent-template

"$TEMPLATE/scripts/render-agent-context.sh" --runtime gemini-cli > GEMINI.md
ln -sfn "$TEMPLATE/skills" skills
ln -sfn "$TEMPLATE/product-kb" product-kb
```

## 2. Run

```bash
cd ~/sdr-agent
gemini
```

Headless one-off:

```bash
gemini -p "Research this lead and draft a BANT qualification question: ..."
```

## 3. Heartbeat

```cron
0 9 * * * cd $HOME/sdr-agent && gemini -p "Run the HEARTBEAT.md checks. Report only if action is needed; otherwise answer HEARTBEAT_OK." >> .state/heartbeat.log 2>&1
```

```bash
export SDR_HOME="$HOME/sdr-agent/.state"
```

## 4. Channels

Gemini CLI supports MCP servers. Attach a WhatsApp Cloud API, Telegram, or email
MCP server, or run a webhook bridge that calls `gemini -p` per inbound message
and sends the reply back. The expected tool operations are in
[`workspace/TOOLS.md`](../workspace/TOOLS.md).

## 5. Notes

- Gemini CLI's large context window handles the full bundle plus `TOOLS.md`;
  you do not need to pre-summarize the layers.
- Keep `GEMINI.md` regenerated after editing `workspace/`:
  `./scripts/render-agent-context.sh --runtime gemini-cli > GEMINI.md`.
- If you use a different Gemini entry point (API, Vertex), load the same bundle
  as the system instruction; see [custom.md](./custom.md).
