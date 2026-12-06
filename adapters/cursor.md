# Cursor adapter

Cursor loads project rules from `.cursor/rules/*.mdc`. Wrap the rendered bundle
in rule frontmatter and keep the skills and catalog reachable from the project
root.

## 1. Add the rule

```bash
mkdir -p ~/sdr-agent/.cursor/rules && cd ~/sdr-agent
TEMPLATE=~/b2b-sdr-agent-template

{
  printf '%s\n' '---' 'description: B2B SDR operating context' 'alwaysApply: true' '---' ''
  "$TEMPLATE/scripts/render-agent-context.sh" --runtime cursor
} > .cursor/rules/b2b-sdr.mdc

ln -sfn "$TEMPLATE/skills" skills
ln -sfn "$TEMPLATE/product-kb" product-kb
```

Open the folder in Cursor. The rule applies to every chat and inline edit in
that workspace.

## 2. Use it

- **Chat**: ask for a qualification, follow-up, quote, or pipeline review.
- **Inline edit**: edit a skill or the catalog and let the rule keep the sales
  logic consistent.
- **Background agents**: point a Cursor background agent at the repo for longer
  tasks such as enriching the product catalog.

## 3. Scheduling and channels

Cursor is an IDE, not a 24/7 runtime. For continuous lead handling, run the
heartbeat on a headless runtime ([Claude Code](./claude-code.md),
[Codex](./codex.md), [Gemini CLI](./gemini-cli.md), or
[OpenClaw](./openclaw.md)) and use Cursor for authoring and review.

Cursor supports MCP servers, so you can attach a WhatsApp Cloud API, Telegram,
or email MCP server for manual sends during a session. Keep credentials in the
MCP server's secret store, never in the workspace.

## 4. State

Skill scripts write to `SDR_HOME` (default `~/.b2b-sdr`). Set it per project if
you want state scoped to this workspace:

```bash
export SDR_HOME="$HOME/sdr-agent/.state"
```
