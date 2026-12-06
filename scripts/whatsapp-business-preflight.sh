#!/usr/bin/env bash
# WhatsApp Business Cloud API preflight — read-only credential check.
#
# Use the same three values for:
#   • xAI GrokBot → WhatsApp Business connector
#   • OpenClaw WhatsApp Cloud API channel (openclaw-whatsapp-cloud)
#
# Usage:
#   export WHATSAPP_ACCESS_TOKEN="EAAG..."
#   export WHATSAPP_BUSINESS_ACCOUNT_ID="123456789012345"
#   export WHATSAPP_PHONE_NUMBER_ID="987654321098765"
#   ./scripts/whatsapp-business-preflight.sh
#
# The access token is never printed and never placed in a URL or argv:
# it is written to a 0600 temp file that curl reads with -H @file.
#
# Graph API version can be overridden: GRAPH_API_VERSION=v23.0 ...

set -euo pipefail

GRAPH_API_VERSION="${GRAPH_API_VERSION:-v25.0}"
API="https://graph.facebook.com/${GRAPH_API_VERSION}"

fail() { printf 'FAIL  %s\n' "$*" >&2; exit 1; }
ok()   { printf 'OK    %s\n' "$*"; }
warn() { printf 'WARN  %s\n' "$*"; }

command -v curl >/dev/null 2>&1 || fail "curl is required"
command -v jq   >/dev/null 2>&1 || fail "jq is required (brew install jq / apt install jq)"

TOKEN="${WHATSAPP_ACCESS_TOKEN:-}"
WABA="${WHATSAPP_BUSINESS_ACCOUNT_ID:-}"
PHONE="${WHATSAPP_PHONE_NUMBER_ID:-}"

[ -n "$TOKEN" ] || fail "WHATSAPP_ACCESS_TOKEN is not set"
[ -n "$WABA" ]  || fail "WHATSAPP_BUSINESS_ACCOUNT_ID is not set"
[ -n "$PHONE" ] || fail "WHATSAPP_PHONE_NUMBER_ID is not set"

mask() {
  local value="$1"
  if [ "${#value}" -le 8 ]; then
    printf '****'
  else
    printf '%s…%s' "${value:0:4}" "${value:$((${#value} - 4)):4}"
  fi
}

HEADER_FILE="$(mktemp "${TMPDIR:-/tmp}/waba-headers.XXXXXX")"
chmod 600 "$HEADER_FILE"
trap 'rm -f "$HEADER_FILE"' EXIT
printf 'Authorization: Bearer %s\nAccept: application/json\n' "$TOKEN" > "$HEADER_FILE"

graph() {
  local out
  if ! out="$(curl -sS --max-time 20 -H @"$HEADER_FILE" "${API}/$1")"; then
    printf 'FAIL  Network error talking to graph.facebook.com — check connectivity or proxy settings\n' >&2
    return 1
  fi
  printf '%s' "$out"
}

check_error() {
  local json="$1" label="$2"
  if jq -e '.error' >/dev/null 2>&1 <<<"$json"; then
    local code msg
    code="$(jq -r '.error.code // "?"' <<<"$json")"
    msg="$(jq -r '.error.message // "unknown error"' <<<"$json")"
    fail "${label} (code ${code}): ${msg}"
  fi
}

printf '\nWhatsApp Business preflight · Graph API %s\n' "$GRAPH_API_VERSION"
printf 'WABA %s · Phone %s\n\n' "$(mask "$WABA")" "$(mask "$PHONE")"

# 1) Token identity
me="$(graph "me?fields=id,name")"
check_error "$me" "Access token rejected"
ok "Access token accepted (identity: $(jq -r '.name // .id // "unknown"' <<<"$me"))"

# 2) Phone number ID
phone_json="$(graph "${PHONE}?fields=display_phone_number,verified_name,quality_rating,platform_type")"
check_error "$phone_json" "Phone number ID rejected"
ok "Phone number ID valid: $(jq -r '.display_phone_number // "?"' <<<"$phone_json") ($(jq -r '.verified_name // "unverified"' <<<"$phone_json"), quality: $(jq -r '.quality_rating // "unknown"' <<<"$phone_json"))"

# 3) WABA
waba_json="$(graph "${WABA}?fields=name,account_review_status,business_verification_status,timezone_id")"
check_error "$waba_json" "WhatsApp Business Account ID rejected"
ok "WABA valid: $(jq -r '.name // "?"' <<<"$waba_json") (review: $(jq -r '.account_review_status // "unknown"' <<<"$waba_json"), business: $(jq -r '.business_verification_status // "unknown"' <<<"$waba_json"))"

# 4) The phone number must belong to the WABA
numbers="$(graph "${WABA}/phone_numbers?fields=id,display_phone_number,verified_name&limit=100")"
check_error "$numbers" "Cannot list phone numbers for this WABA"
if jq -e --arg id "$PHONE" '.data[] | select(.id == $id)' >/dev/null 2>&1 <<<"$numbers"; then
  ok "Phone number ID belongs to this WABA"
else
  fail "Phone number ID is not listed under this WABA ($(jq -r '.data | length' <<<"$numbers") number(s) found)"
fi

# 5) Webhook subscription (informational)
subs="$(graph "${WABA}/subscribed_apps")"
if jq -e '.error' >/dev/null 2>&1 <<<"$subs"; then
  warn "Cannot read subscribed apps — token likely lacks whatsapp_business_management"
elif [ "$(jq -r '.data | length' <<<"$subs")" -gt 0 ]; then
  ok "Webhook app subscribed: $(jq -r '[.data[] | (.whatsapp_business_api_data.name // .whatsapp_business_api_data.id // "unknown")] | join(", ")' <<<"$subs")"
else
  warn "No app is subscribed to this WABA yet — inbound messages will not arrive until GrokBot (or your gateway) subscribes"
fi

cat <<EOF

Ready to paste into GrokBot → WhatsApp Business:
  WhatsApp Business Account ID: $(mask "$WABA")
  Phone number ID:              $(mask "$PHONE")
  Access token:                 $(mask "$TOKEN")  (read from your environment)

Next: x.ai/bot → Connectors → WhatsApp Business → Add to Grok Bot.
Guide: docs/GROKBOT-WHATSAPP-BUSINESS.md
EOF
