# Handover — Prossima Sessione

**Ultima sessione**: 2026-12-06 (chiusura ciclo audit esterno + self-audit 2026-Q4) · **Da sovrascrivere** a fine di ogni sessione futura (`7_COLLABORATION` Area A) — non è un log che cresce, è lo stato attuale.

---

## 📍 Stato al 2026-12-06

- `main` contiene tutto il lavoro dell'audit (PR #1, #3, #4, #5, #6). Release `v1.7.0` pubblicata il 2026-12-03.
- **CI di `main` rossa — atteso**: l'unica causa è il secret `LEAK_DENYLIST` mancante (Check 5), verificata sul log del run del 2026-12-06. Il job `alarm` ha aperto l'**issue #7** (`ci-alarm`, assegnata all'owner): primo allarme reale del sistema. Si chiude da sola dopo [LOCAL_ACTIONS.md](./LOCAL_ACTIONS.md) A2.
- Voto composito ufficiale **5.7/10** (revisore esterno, [HEALTH.md](./HEALTH.md)). Prossimo self-audit **2027-03-05** (Check 6 allarma se scade).
- Restano da cancellare a mano 5 branch già uniti (il proxy delle sessioni cloud non lo permette): elenco in LOCAL_ACTIONS A1.

## 🎯 Primo task esplicito

1. **Owner**: [LOCAL_ACTIONS.md](./LOCAL_ACTIONS.md), nell'ordine A2 (secret, poi Run workflow: CI verde e issue #7 chiusa), A1, A5, poi la parte B dal PC.
2. **Sessione cloud**: incolla il prompt qui sotto in una nuova chat.

---

## 🤖 Prompt per la prossima chat cloud (copia e incolla)

```text
Lavoriamo sulla mia repo GitHub andreafinazziinfo/operational-engineering-framework
(manuale di ingegneria in italiano). Riprendi da dove si è fermata la sessione precedente.

Prima di tutto:
1. Clona la repo e leggi AGENTS.md, NEXT_SESSION.md, LOCAL_ACTIONS.md, HEALTH.md
   (Parte 2: self-audit 2026-Q4) e TECHNICAL_DEBT_LEDGER.md.
2. Verifica lo stato reale su GitHub (non fidarti dei file): esito dell'ultima CI su main,
   issue #7 (ci-alarm) aperta o chiusa, PR aperte (anche Dependabot), branch rimasti,
   ultima release. Dimmi in poche righe cosa è cambiato rispetto a NEXT_SESSION.md.

Come lavorare (mie preferenze):
- Lancia sub-agent con Sonnet per i lavori sulla repo, una PR dedicata per ogni blocco,
  e fai tu il controllo finale (rilancia i check, leggi i diff) prima del push.
- Prima di ogni push: bash scripts/check_consistency.sh, bash scripts/test_hooks.sh,
  actionlint (pip install actionlint-py) se tocchi i workflow.
- Mai scrivere nel repo nomi di miei progetti privati, host, provider o luoghi (Pilastro 8).
- Non aggiungere repo private alla sessione se non te le nomino io.
- Ciò che si può fare solo dal mio PC Windows o dalle impostazioni GitHub va in LOCAL_ACTIONS.md.
- Limiti noti della sessione cloud: non può cancellare branch né creare secret;
  il merge lo faccio io salvo richiesta esplicita.

Cose da fare, in ordine:
a) Se l'issue #7 è ancora aperta e la CI di main rossa: ricordami LOCAL_ACTIONS A2.
   Se il secret c'è ma l'issue è aperta, indaga il job `alarm` (è un bug).
b) TD-003: Check 1 di scripts/check_consistency.sh ignora le ancore dei link (#sezione).
   Valuta se aggiungere il controllo delle ancore in modo semplice; se costa troppo, motiva e chiudi.
c) TD-005: 1_DESIGN va caricato intero per usare solo i Pilastri 1-2 su STANDARD.
   Proponi la soluzione più leggera (es. intervalli di riga in 4_AI_AGENT sez. B) senza
   creare file nuovi se non serve.
d) Problema #13 del self-audit (HEALTH.md Parte 2): testo "BENCHMARK.md" con link a HEALTH.md
   nel log, "Elephant-Goldfish" citato senza spiegazione. Correggi.
e) Se ti do i nomi dei 2 progetti che usano il manuale come submodule: una PR per ciascuno
   con submodule sull'ultima release e hook via "$CLAUDE_PROJECT_DIR"/docs/framework/.claude/hooks/
   (vedi LOCAL_ACTIONS B4 e ADOPTION_GUIDE.md).
f) A fine sessione: aggiorna NEXT_SESSION.md (stato + nuovo prompt) e LOCAL_ACTIONS.md,
   voce nel SELF_IMPROVEMENT_LOG.md solo se è successo qualcosa di degno di nota,
   e se ci sono modifiche sostanziali proponimi una release (Actions → Release, la lancio io).
```

---

## 📋 Backlog — cosa manca, in ordine di priorità onesta

| # | Cosa | Stato |
|---|---|---|
| 1 | Azioni dell'owner (secret, branch, storia pubblica, test hook su Windows, fork) | Aperto — [LOCAL_ACTIONS.md](./LOCAL_ACTIONS.md) |
| 2 | Debito tecnico TD-002..005 | Aperto — [TECHNICAL_DEBT_LEDGER.md](./TECHNICAL_DEBT_LEDGER.md); TD-003/005 fattibili in cloud; TD-004 = secret mancante (owner) (prompt sopra) |
| 3 | Validazione esterna ([HEALTH.md](./HEALTH.md) dim. 7, 2/10) | Non manifatturabile — richiede adozione fuori dall'owner; `README.en.md` è la predisposizione |
| 4 | `SPEC_TEMPLATE.md` usato su altre 2 occasioni reali (dim. 6) | Aperto — serve lavoro vero su un progetto |
| 5 | Elephant-Goldfish (plugin Claude Code di revisione a occhi freschi, `google/elephant-goldfish-model`) | Da provare dal PC, 3 usi poi tenere o togliere — LOCAL_ACTIONS B5 |
| 6 | Percorso B di `ADOPTION_GUIDE.md` (progetto nuovo) | Dedotto, mai eseguito |
| 7 | Pilastro sustainability, test strategy dedicata | Bassa priorità, nessuna pressione reale |

**Non aggiungere altro senza un motivo verificato.**

---

## ✅ Cosa è stato fatto (2026-12-03 → 2026-12-06)

- Audit esterno (incidente #16): ADR-014/015 rimossi, Check 5 denylist, gitleaks, hook git estesi + 64 test, CI riattivata, README 497 → 118 righe, `HEALTH.md`, `QUICK_LIGHT.md`, `4_AI_AGENT` v1.8
- CI: allarme su issue `ci-alarm`, Actions fissate a SHA + Dependabot (checkout v7, gitleaks v3, Node 24), workflow Release da cellulare, `README.en.md`
- Self-audit 2026-Q4 a occhi freschi (incidente #17): composito ufficiale 5.7/10; Check 5 bloccante su `main`, Check 6 scadenza self-audit, skill allineata su CRITICO, una sola definizione di LIGHT, TD-002..005
- 2026-12-06: verificato il primo allarme reale (issue #7) — causa unica il secret mancante, come progettato

## ⚠️ Cosa NON è ancora verificato

- Chiusura automatica di un issue `ci-alarm` (succederà dopo LOCAL_ACTIONS A2)
- Arrivo della notifica dell'issue #7 sul telefono dell'owner
- Hook in una sessione Claude Code reale, su Windows e su macOS (TD-002)
- Sparse-checkout per escludere `executive/` sui fork reali

## 🔗 Riferimenti

[README.md](./README.md) · [LOCAL_ACTIONS.md](./LOCAL_ACTIONS.md) · [HEALTH.md](./HEALTH.md) · [SELF_IMPROVEMENT_LOG.md](./SELF_IMPROVEMENT_LOG.md) · [TECHNICAL_DEBT_LEDGER.md](./TECHNICAL_DEBT_LEDGER.md) · [ADOPTION_GUIDE.md](./ADOPTION_GUIDE.md)
