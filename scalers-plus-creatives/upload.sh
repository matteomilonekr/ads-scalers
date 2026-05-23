#!/usr/bin/env bash
# Upload delle 4 creative scalers+ Claude Code 2.0 sull'ad account scalers+.
# Le creative restano "library only" (non collegate ad ad set) — equivalente a draft.
#
# Prerequisiti:
#   1. Python 3.12+ e Meta Ads CLI installati:
#        pip install meta-ads-cli         # o `uv tool install meta-ads-cli`
#   2. Variabili d'ambiente:
#        export META_ACCESS_TOKEN="<token utente con ads_management>"
#        export META_AD_ACCOUNT_ID="<ad account id di scalers+>"
#        export META_PAGE_ID="<facebook page id di scalers+>"
#        export SCALERS_LANDING_URL="https://<landing iscrizione scalers+>"
#   3. Eseguito dalla directory scalers-plus-creatives/ (dove sono i 4 PNG).

set -euo pipefail

: "${META_ACCESS_TOKEN:?Devi esportare META_ACCESS_TOKEN}"
: "${META_AD_ACCOUNT_ID:?Devi esportare META_AD_ACCOUNT_ID}"
: "${SCALERS_LANDING_URL:?Devi esportare SCALERS_LANDING_URL (es. https://scalersplus.com/claude-code-2)}"

# ---- Step 0: discover page_id se non già settato -------------------------
if [[ -z "${META_PAGE_ID:-}" ]]; then
  echo ">> META_PAGE_ID non settato. Pagine disponibili sull'ad account:"
  meta ads page list --output json | jq -r '.[] | "\(.page_id)  \(.page_name)"'
  echo ""
  echo "Esporta META_PAGE_ID=<page_id> e rilancia."
  exit 1
fi

echo ">> Ad account: $META_AD_ACCOUNT_ID"
echo ">> Page id:    $META_PAGE_ID"
echo ">> Landing:    $SCALERS_LANDING_URL"
echo ""

# ---- Step 1: Variante 1 — Hook completo ----------------------------------
echo ">> [1/4] Creating v1_hook ..."
meta ads creative create \
  --name "SCALERS_claude_code_v1_hook" \
  --page-id "$META_PAGE_ID" \
  --image ./v1_hook.png \
  --body "Claude Code 2.0 + MCP Meta Agent OS V2.

Un percorso completo da 8 ore per collegare Claude a +100M di ads e scalare le tue campagne Meta in modo operativo.

Dentro: workflow ripetibili, framework testati, esempi reali. Niente fuffa.

+100 freelancer e agenzie ci sono già passati. Tocca a te." \
  --title "Percorso Claude Code 2.0 — scalers+" \
  --link-url "$SCALERS_LANDING_URL" \
  --call-to-action SIGN_UP \
  --output json | tee v1_hook.creative.json

# ---- Step 2: Variante 2 — Social proof -----------------------------------
echo ">> [2/4] Creating v2_social ..."
meta ads creative create \
  --name "SCALERS_claude_code_v2_social" \
  --page-id "$META_PAGE_ID" \
  --image ./v2_social.png \
  --body "Oltre 100 freelancer e agenzie italiane si sono già formati sul percorso Claude Code 2.0 di scalers+.

8 ore operative, framework MCP Meta Agent OS V2 incluso, accesso alla community che scala davvero.

Prossimo iscritto sei tu?" \
  --title "La community che scala davvero" \
  --link-url "$SCALERS_LANDING_URL" \
  --call-to-action SIGN_UP \
  --output json | tee v2_social.creative.json

# ---- Step 3: Variante 3 — Authority / Tech -------------------------------
echo ">> [3/4] Creating v3_authority ..."
meta ads creative create \
  --name "SCALERS_claude_code_v3_authority" \
  --page-id "$META_PAGE_ID" \
  --image ./v3_authority.png \
  --body "Da prompt a campagna Meta in un solo comando.

Il framework MCP Meta Agent OS V2 collega Claude Code a +100M di ads analizzati: brief, varianti, copy, targeting — tutto in pipeline.

Per marketers tecnici che vogliono smettere di indovinare." \
  --title "Da prompt a campagna in 1 comando" \
  --link-url "$SCALERS_LANDING_URL" \
  --call-to-action LEARN_MORE \
  --output json | tee v3_authority.creative.json

# ---- Step 4: Variante 4 — Urgency ----------------------------------------
echo ">> [4/4] Creating v4_urgency ..."
meta ads creative create \
  --name "SCALERS_claude_code_v4_urgency" \
  --page-id "$META_PAGE_ID" \
  --image ./v4_urgency.png \
  --body "AUMENTO PRICING IL 31 MAGGIO — ULTIMI GIORNI

Il percorso Claude Code 2.0 + MCP Meta Agent OS V2 cambia prezzo a fine mese.

Dentro: 8 ore operative, framework Meta-ready, community attiva.

Blocca il prezzo attuale prima che salga." \
  --title "Aumento pricing 31 maggio — entra ora" \
  --link-url "$SCALERS_LANDING_URL" \
  --call-to-action SIGN_UP \
  --output json | tee v4_urgency.creative.json

echo ""
echo "✓ Tutte e 4 le creative caricate."
echo "Creative IDs:"
for f in v1_hook v2_social v3_authority v4_urgency; do
  cid=$(jq -r '.id // .creative_id' "${f}.creative.json")
  echo "  ${f}: ${cid}"
done
echo ""
echo "Prossimo step (manuale): collegale a un ad set scegliendo tu in che adset attivarle."
echo "Esempio:"
echo "  meta ads ad create <ADSET_ID> --name \"SCALERS_v1_hook\" --creative-id <CREATIVE_ID>"
