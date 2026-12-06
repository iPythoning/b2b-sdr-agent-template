# Connect GrokBot to WhatsApp Business

[GrokBot](https://x.ai/bot) is xAI's hosted AI teammate. Its **WhatsApp Business** connector lets a GrokBot send and receive WhatsApp messages, and manage templates, contacts, and phone numbers — without running a server or writing webhook code.

This guide covers the connector that xAI publishes on the Cursor Marketplace, plus the self-hosted equivalent in this repo.

| Path | Who runs the agent | Webhook | Best for |
|------|--------------------|---------|----------|
| **GrokBot + WhatsApp Business connector** | xAI (hosted) | Managed by GrokBot | Fastest way to put Grok on a business number |
| **This repo + OpenClaw** | You (VPS) | You expose a public HTTPS URL | Full control, CRM, 10-stage SDR workflow |
| **[PulseAgent](https://pulseagent.io/app)** | PulseAgent (hosted) | Managed | A six-person digital sales team, no setup |

All three use the same Meta credentials: **WhatsApp Business Account ID**, **access token**, and **phone number ID**.

---

## What you need

| Field | What it is | Where to find it |
|-------|------------|------------------|
| **WhatsApp Business Account ID** (WABA ID) | The container for your business number, templates, and messaging limits | Meta Business Suite → Settings → Accounts → WhatsApp accounts; or your Meta app → WhatsApp → API Setup |
| **Phone number ID** | Meta's internal ID for the sender number — **not** the phone number itself | Meta app → WhatsApp → API Setup → "From" number |
| **Access token** | A System User token with WhatsApp permissions | Business Settings → Users → System users → Generate token |

You also need:

- A Meta Business Portfolio with a WhatsApp Business Account
- A phone number that can receive the verification code (a number not currently on the WhatsApp consumer app)
- GrokBot access — eligibility has widened since launch; at the time of writing it spans **SuperGrok / SuperGrok Plus / SuperGrok Heavy** and **Cursor Pro / Pro+ / Ultra**. Check [x.ai/bot](https://x.ai/bot) for the current list.

---

## Step 1 — Create the system-user token

Use a **System User**, not your personal Facebook login. System-user tokens are revocable, scoped, and survive staff changes.

1. Open **Meta Business Suite → Settings → Users → System users**.
2. Create a system user (role: Admin or Employee) and assign it:
   - The Meta app that owns your WhatsApp product
   - The WhatsApp Business Account asset, with **Full control** (or at minimum *Manage WhatsApp Business Accounts*)
3. Click **Generate new token**, select the app, and enable exactly these scopes:

```
whatsapp_business_messaging
whatsapp_business_management
```

4. Copy the token once and store it in a password manager or your server's secret store. Meta will not show it again.

> **Do not** use a temporary token from the API Setup page for production. Those expire in 24 hours.

---

## Step 2 — Verify before you paste

Run the read-only preflight script from this repo:

```bash
export WHATSAPP_ACCESS_TOKEN="EAAG..."
export WHATSAPP_BUSINESS_ACCOUNT_ID="123456789012345"
export WHATSAPP_PHONE_NUMBER_ID="987654321098765"

./scripts/whatsapp-business-preflight.sh
```

It checks that:

- the token is accepted,
- the phone number ID exists and is readable,
- the WABA is readable and its review status,
- the phone number actually belongs to that WABA,
- an app is subscribed to the WABA's webhooks.

The token is never printed and never placed in a URL or shell argument. Expected output:

```
OK    Access token accepted (identity: My Company System User)
OK    Phone number ID valid: +1 555 010 1234 (My Company, quality: GREEN)
OK    WABA valid: My Company WABA (review: APPROVED, business: verified)
OK    Phone number ID belongs to this WABA
OK    Webhook app subscribed: Grok Bot
```

If a check fails, fix it before touching GrokBot — the connector will show the same error.

---

## Step 3 — Add the connector in GrokBot

1. Open [x.ai/bot](https://x.ai/bot) (desktop app) and sign in.
2. Go to **Connectors** (or open the connector page directly: [WhatsApp Business for Grok Bot](https://x.ai/bot/plugin/75770130/whatsapp-business)).
3. Click **Add to Grok Bot**.
4. Paste the three values:

   | Form field | Value |
   |------------|-------|
   | WhatsApp Business Account ID | your WABA ID |
   | Access token | the system-user token |
   | Phone number ID | the sender number's Meta ID |

5. Save, then send a test message from your own phone to the business number.
6. Reply from GrokBot and confirm delivery on the phone.

GrokBot registers the webhook for you. You do **not** need a public URL, ngrok, or a reverse proxy for this path.

---

## Step 4 — Production checklist

- **24-hour customer service window.** Free-form replies are allowed for 24 hours after the customer's last message. Outside that window, send an approved **template** instead. The connector can manage templates.
- **Templates.** Create and get them approved in Meta Business Suite before a campaign. Utility templates for order updates, marketing templates for re-engagement.
- **Token rotation.** Set a reminder to rotate the system-user token before it expires. Keep one system user per integration so revoking GrokBot does not break your other tools.
- **Least privilege.** The two WhatsApp scopes above are enough. Do not grant ads, pages, or catalog permissions.
- **Number quality.** Watch the quality rating in WhatsApp Manager. Aggressive cold outreach lowers it and can restrict the number.
- **Data boundary.** Messages transit both Meta and xAI. Confirm this matches your customer data policy before connecting a production number.
- **Test number first.** Meta's test number can only message recipients you explicitly add. Use it to validate the connector before switching to the production number.

---

## Troubleshooting

| Symptom | Likely cause | Fix |
|---------|--------------|-----|
| Connector rejects the token | Expired, revoked, or wrong app | Generate a new system-user token with both scopes |
| `(#190) Invalid OAuth access token` | Token expired or was rotated | Regenerate and update the connector |
| `(#100) Invalid parameter` | WABA ID and phone number ID mixed up | Phone number ID is not the phone number; re-check API Setup |
| `131030` recipient not in allowed list | Using the test number | Add the recipient in API Setup, or move to the production number |
| `131047` re-engagement required | 24-hour window closed | Send an approved template |
| `132000` template parameter mismatch | Wrong number of variables | Match the template body exactly |
| Inbound messages never arrive | Webhook not subscribed | Re-add the connector; check `subscribed_apps` in the preflight |
| Outbound works, inbound silent | App in development mode or webhook misconfigured | Switch the app to Live and re-subscribe |

---

## Self-hosted alternative (this repo)

If you want the agent, CRM, memory, and 10-stage SDR workflow on your own server, use the OpenClaw Cloud API channel instead of GrokBot:

```bash
openclaw plugins install openclaw-whatsapp-cloud
```

Then set:

```bash
WHATSAPP_ACCESS_TOKEN="EAAG..."
WHATSAPP_PHONE_NUMBER_ID="987654321098765"
WHATSAPP_APP_SECRET="..."          # Meta app secret, verifies webhook signatures
WHATSAPP_VERIFY_TOKEN="..."        # any random string you choose
WHATSAPP_GRAPH_API_VERSION="v25.0"
```

Expose the gateway over HTTPS and register the callback URL + verify token in Meta → WhatsApp → Configuration. The plugin handles signature verification, text, voice notes, and agent-driven replies.

The rest of this repo — `workspace/`, skills, product KB, quotation generator, Chroma memory — runs unchanged on top of that channel.

> **WhatsApp Web vs Cloud API:** the default `WHATSAPP_ENABLED=true` channel in `deploy/config.sh` uses WhatsApp Web (Baileys) via OpenClaw. It is fine for a single operator number, but it is not the official API. For multi-tenant or compliance-sensitive deployments, use the Cloud API channel above.

---

## Related

- [Grok API setup in this repo](../README.md#model-providers) — use Grok 4.7 as the SDR's model
- [OpenClaw xAI provider docs](https://docs.openclaw.ai/providers/xai)
- [Meta WhatsApp Cloud API docs](https://developers.facebook.com/docs/whatsapp/cloud-api)
- [openclaw-whatsapp-cloud plugin](https://github.com/shqear93/openclaw-whatsapp-cloud)
- [PulseAgent hosted team](https://pulseagent.io/app)
