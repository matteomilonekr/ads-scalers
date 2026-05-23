# scalers+ — Claude Code 2.0 launch creatives

4 static ad variants per il lancio del percorso **Claude Code 2.0 + MCP Meta Agent OS V2** di scalers+.

Format: 1080×1350 verticale 4:5, ready per Meta feed / Instagram / Stories crop.

## Campaign context

- **Brand:** scalers+ (Scalers Plus)
- **Prodotto:** Percorso Claude Code 2.0 + MCP Meta Agent OS V2 — 8 ore operative
- **Pubblico:** Freelancer marketing, agenzie, founder italiani che gestiscono ads Meta
- **Promessa:** "Collega Claude a +100M di ads" — automazione/scaling di campagne Meta via Claude Code + MCP
- **Social proof:** +100 freelancer e agenzie già formate
- **Deadline:** Aumento pricing **31 maggio**
- **CTA primaria:** "CLICCA SU JOIN" → landing iscrizione
- **Bonus:** Anche WhatsApp Agent in arrivo

## Visual identity

- Sfondo: nero profondo
- Accenti: viola neon `#7C3AED`, arancio `#FB923C`, giallo ribbon `#FACC15`
- Wordmark: `scalers+` top-right
- Typography: condensed sans-serif bold, italiano
- Mood: tech / direct-response / premium

## I 4 angle

| # | Angle | File | Hook visivo |
|---|-------|------|-------------|
| 1 | **Hook completo** | `v1_hook.png` | Spokesperson + tutta la stack di info (replica del reference) |
| 2 | **Social proof** | `v2_social.png` | Grid avatar `+100 FREELANCER & AGENZIE GIÀ FORMATE` |
| 3 | **Authority / tech** | `v3_authority.png` | Terminale `DA PROMPT A CAMPAGNA IN UN SOLO COMANDO` |
| 4 | **Urgency** | `v4_urgency.png` | Calendario 31 maggio + `BLOCCA IL PREZZO ORA` |

## Generazione

- **Tool:** Higgsfield MCP (`generate_image`)
- **Modello richiesto:** `nano_banana_pro` (Google, top text rendering)
- **Modello effettivo:** `nano_banana_2` (downgrade automatico server-side)
- **Resolution:** 2k, aspect 4:5
- **Costo totale:** ~8 credits Higgsfield (~$0.40 stimati su piano ultra)
- **Job IDs:** vedi `_manifest.json`

Nota: la skill `gpt-image-2-generator` allegata nello zip era l'idea originale (GPT Image 2 + thinking mode), ma la `OPENAI_API_KEY` bundled nello `.env` restituiva 401 (revocata) e OpenRouter non espone `/v1/images/generations` per i modelli immagine. Switch su Higgsfield MCP per non bloccare il lancio.

## Upload Meta Ads

Script in `upload.sh` — modellato su `rox10ltd-creatives/upload.sh`. Carica le 4 creative come "library only" (draft) sull'ad account scalers+; vanno poi collegate manualmente all'ad set giusto.

**Pre-requisiti** prima di eseguire `./upload.sh`:

```bash
export META_ACCESS_TOKEN="<token utente con ads_management>"
export META_AD_ACCOUNT_ID="<ad account id di scalers+>"
export META_PAGE_ID="<facebook page id di scalers+>"
export SCALERS_LANDING_URL="https://<landing iscrizione>"  # placeholder, da settare
```

## Reference image

Il reference visivo di partenza è la creative scalers+ "PERCORSO COMPLETO CLAUDE CODE 2.0" condivisa dall'utente (uomo con cappuccio scuro, neon viola, ribbon giallo, badge `scalers+` top-right).

## Next steps

1. Settare `SCALERS_LANDING_URL` con la pagina di iscrizione reale
2. Eseguire `./upload.sh` per pushare le 4 creative in library
3. Creare 1 campaign + ad set in Meta Ads Manager
4. Collegare le 4 creative all'ad set (split test 4-way)
5. Budget iniziale consigliato: €20-40/giorno per 3-5 giorni → cherry-pick winner
