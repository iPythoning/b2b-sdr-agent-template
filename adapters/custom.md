# Custom agent loop

Any runtime that accepts a system prompt can run this template. The bundle is
plain Markdown; skills are files; the catalog is JSON. You provide the model
client, tool execution, scheduling, and transport.

## 1. Render the bundle

```bash
./scripts/render-agent-context.sh --runtime custom > agent-context.md
```

`agent-context.md` contains all seven layers, the skill index, and the product
catalog. Keep `skills/` and `product-kb/` beside it if your tools can read
files, or inline the skill bodies your deployment needs.

## 2. Minimal OpenAI-compatible loop

Works with xAI Grok, DeepSeek, OpenAI, Kimi, Qwen, or any compatible endpoint:

```python
import os
from pathlib import Path
from openai import OpenAI

context = Path("agent-context.md").read_text()
client = OpenAI(
    base_url=os.environ.get("SDR_BASE_URL", "https://api.x.ai/v1"),
    api_key=os.environ["SDR_API_KEY"],
)

messages = [{"role": "system", "content": context}]

def handle_customer_turn(text: str) -> str:
    messages.append({"role": "user", "content": text})
    reply = client.chat.completions.create(
        model=os.environ.get("SDR_MODEL", "grok-4.7"),
        messages=messages,
    ).choices[0].message.content
    messages.append({"role": "assistant", "content": reply})
    return reply
```

## 3. Wire the rest

| Concern | Implementation |
|---------|----------------|
| Tools | Register functions for CRM, catalog lookup, quote generation, and channel sends; expose them to the model as tool calls. |
| Memory | Use `skills/chroma-memory/chroma.mjs` or `skills/supermemory/sm.mjs`; both honour `SDR_HOME`. |
| Heartbeat | Run `HEARTBEAT.md` daily per timezone via cron, a queue worker, or your platform's scheduler. |
| Channels | Receive webhooks from Meta Cloud API / Telegram / email, call `handle_customer_turn`, send the reply. |
| Human takeover | Add an approval queue for quotes and commitments; the pipeline already marks which stages need owner sign-off. |

## 4. Framework examples

- **LangGraph** — one graph node that loads the bundle as the system message,
  one tool node for CRM and channel operations, one scheduled branch for the
  heartbeat.
- **CrewAI** — one agent whose `backstory` and `goal` come from `SOUL.md` and
  `IDENTITY.md`; the pipeline stages become tasks.
- **OpenAI Agents SDK** — `instructions=context`, tools for CRM and messaging,
  a scheduled job for the heartbeat.

## 5. Guardrails

- Never let the model write credentials into workspace files or chat context.
- Keep quote and commitment approval human-gated; `workspace/AGENTS.md` defines
  the boundary.
- Log every tool call so operators can audit what the SDR did.
