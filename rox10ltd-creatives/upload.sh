#!/usr/bin/env bash
# Upload delle 4 creative Higgsfield sull'ad account ROIX10 LTD (348082034414293).
# Le creative restano "library only" (non collegate ad ad set) — equivalente a draft.
#
# Prerequisiti:
#   1. Python 3.12+ e Meta Ads CLI installati:
#        pip install meta-ads-cli         # o `uv tool install meta-ads-cli`
#   2. Variabili d'ambiente:
#        export META_ACCESS_TOKEN="<il tuo token utente con ads_management>"
#        export META_AD_ACCOUNT_ID="348082034414293"
#        export META_PAGE_ID="<page id da usare>"   # vedi step 0 sotto
#   3. Eseguito dalla directory rox10ltd-creatives/ (dove sono i 4 PNG).

set -euo pipefail

: "${META_ACCESS_TOKEN:?Devi esportare META_ACCESS_TOKEN}"
: "${META_AD_ACCOUNT_ID:?Devi esportare META_AD_ACCOUNT_ID (= 348082034414293)}"

LANDING_URL="https://www.skool.com/community-di-scalers-paid"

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
echo ">> Landing:    $LANDING_URL"
echo ""

# ---- Step 1: Variante 1 — Hook empatico ----------------------------------
echo ">> [1/4] Creating v1_hook ..."
meta ads creative create \
  --name "ROIX10_iscrizioni_higgsfield_v1_hook" \
  --page-id "$META_PAGE_ID" \
  --image ./v1_hook.png \
  --body "Stai ancora cercando la strada per scalare il tuo business online?

Nella community Scalers Paid trovi il framework, il confronto con +100 marketers attivi e le risorse aggiornate ogni settimana.

Da 0 a 10K mensili, un passo alla volta." \
  --title "Entra nella community Scalers" \
  --link-url "$LANDING_URL" \
  --call-to-action SIGN_UP \
  --output json | tee v1_hook.creative.json

# ---- Step 2: Variante 2 — Social proof -----------------------------------
echo ">> [2/4] Creating v2_social ..."
meta ads creative create \
  --name "ROIX10_iscrizioni_higgsfield_v2_social" \
  --page-id "$META_PAGE_ID" \
  --image ./v2_social.png \
  --body "+109 marketers italiani si sono iscritti negli ultimi 30 giorni.

Lo hanno fatto per un motivo: dentro Scalers Paid c'è il framework che funziona, le call mensili con chi scala campagne ogni giorno e i template plug&play.

Prossimo iscritto sei tu?" \
  --title "La community che scala davvero" \
  --link-url "$LANDING_URL" \
  --call-to-action SIGN_UP \
  --output json | tee v2_social.creative.json

# ---- Step 3: Variante 3 — Authority --------------------------------------
echo ">> [3/4] Creating v3_authority ..."
meta ads creative create \
  --name "ROIX10_iscrizioni_higgsfield_v3_authority" \
  --page-id "$META_PAGE_ID" \
  --image ./v3_authority.png \
  --body "Come abbiamo scalato 47 campagne Meta in 14 giorni? Con il framework completo che condividiamo solo dentro la community Scalers Paid.

Dashboard reali, breakdown delle campagne vincenti, template di copy e creative testati.

Se vuoi smettere di indovinare e iniziare a scalare per davvero, entra." \
  --title "Il framework Meta Ads completo" \
  --link-url "$LANDING_URL" \
  --call-to-action LEARN_MORE \
  --output json | tee v3_authority.creative.json

# ---- Step 4: Variante 4 — Urgency ----------------------------------------
echo ">> [4/4] Creating v4_urgency ..."
meta ads creative create \
  --name "ROIX10_iscrizioni_higgsfield_v4_urgency" \
  --page-id "$META_PAGE_ID" \
  --image ./v4_urgency.png \
  --body "ISCRIZIONI APERTE — ULTIMI POSTI

La Community di Scalers chiude le iscrizioni nelle prossime 48 ore.

Dentro: framework Meta Ads testato, +100 marketers attivi, call mensili, template plug&play.

Non aspettare la prossima finestra." \
  --title "Iscriviti ora — chiude domani" \
  --link-url "$LANDING_URL" \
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
echo "  meta ads ad create <ADSET_ID> --name \"ROIX10_v1_hook\" --creative-id <CREATIVE_ID>"
