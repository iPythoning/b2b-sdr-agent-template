# Hermes Agent adapter

Hermes has a maintained port of this template, adapted to its own conventions
(native cron, skill config, built-in WhatsApp):

```bash
hermes skills install github:iPythoning/b2b-sdr-hermes-skill
```

If you are migrating from OpenClaw, run `hermes claw migrate` first, then
install the skill.

→ [**b2b-sdr-hermes-skill**](https://github.com/iPythoning/b2b-sdr-hermes-skill)

## Keep the two in sync

The pipeline, ICP scoring, memory protocol, and skills are the same content.
When you change `workspace/` here, port the change to the Hermes skill repo (or
open an issue there) so both runtimes stay aligned.

## Using this repo directly with Hermes

If you prefer not to install the port, render the portable bundle and load it
as Hermes instructions:

```bash
./scripts/render-agent-context.sh --runtime hermes > agent-context.md
```

Then reference `agent-context.md`, `skills/`, and `product-kb/` from the Hermes
workspace. Hermes supplies the model, cron, and WhatsApp transport.
