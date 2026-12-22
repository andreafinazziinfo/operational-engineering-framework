# Handover — Prossima Sessione

**Ultima sessione**: 2026-12-22 (TD-003, TD-005, self-audit #13) · **Da sovrascrivere** a fine di ogni sessione futura (`7_COLLABORATION` Area A) — non è un log che cresce, è lo stato attuale.

---

## 📍 Stato al 2026-12-22

- PR aperte da unire, in ordine qualsiasi: **#9** (ancore nel Check 1), **#10** (`4_AI_AGENT` v1.9), **#11** (self-audit #13). Poi, **per ultima**, la PR di questo handover: dichiara chiusi TD-003/005, veri solo dopo #9 e #10.
- **CI di `main` rossa** e **issue #7 aperta**: manca ancora il secret `LEAK_DENYLIST` (log del run del 2026-12-21). Il job `alarm` funziona: commenta l'issue a ogni run rosso.
- Ultima release `v1.7.0`. `v1.7.1` proposta: [LOCAL_ACTIONS.md](./LOCAL_ACTIONS.md) A6, bloccata da A2.
- **Scadenza**: l'ultima voce di `SELF_IMPROVEMENT_LOG.md` è del 2026-12-05; dal 2027-01-05 in poi il controllo settimanale segnala anche l'inattività (LOCAL_ACTIONS B6). Non aggiungere voci solo per spegnerlo.

## 🎯 Primo task esplicito

1. **Owner**: LOCAL_ACTIONS A2 (secret + Run workflow), merge delle PR, A1, A6, A5, poi la parte B dal PC.
2. **Sessione cloud**: incolla il prompt qui sotto.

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
- Lancia sub-agent con Sonnet per i lavori sulla repo (Opus per quelli critici),
  una PR dedicata per ogni blocco, e fai tu il controllo finale (rilancia i check, leggi i diff) prima del push.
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
b) Se ti do i nomi dei 2 progetti che usano il manuale come submodule: una PR per ciascuno
   con submodule sull'ultima release e hook via "$CLAUDE_PROJECT_DIR"/docs/framework/.claude/hooks/
   (vedi LOCAL_ACTIONS B4 e ADOPTION_GUIDE.md).
c) Se ti porto l'output dei test hook su Windows o l'esito di Elephant-Goldfish
   (LOCAL_ACTIONS B3, B5): correggi ciò che emerge e registra l'esito (TD-002, log).
d) A fine sessione: aggiorna NEXT_SESSION.md (stato + nuovo prompt) e LOCAL_ACTIONS.md,
   voce nel SELF_IMPROVEMENT_LOG.md solo se è successo qualcosa di degno di nota,
   e se ci sono modifiche sostanziali proponimi una release (Actions → Release, la lancio io).
```

---

## 📋 Backlog

| # | Cosa | Stato |
|---|---|---|
| 1 | Azioni dell'owner (secret, branch, release, storia pubblica, test hook su Windows, fork) | Aperto — [LOCAL_ACTIONS.md](./LOCAL_ACTIONS.md) |
| 2 | Debito tecnico: TD-002 (hook mai provati in sessione reale), TD-004 (secret mancante) | Aperto — [TECHNICAL_DEBT_LEDGER.md](./TECHNICAL_DEBT_LEDGER.md), entrambi richiedono l'owner |
| 3 | Validazione esterna ([HEALTH.md](./HEALTH.md) dim. 7) | Richiede adozione fuori dall'owner |
| 4 | `SPEC_TEMPLATE.md` usato su altre 2 occasioni reali (dim. 6) | Aperto — serve lavoro vero su un progetto |
| 5 | Elephant-Goldfish (plugin Claude Code di revisione a occhi freschi) | Da provare dal PC — LOCAL_ACTIONS B5 |
| 6 | Percorso B di `ADOPTION_GUIDE.md` (progetto nuovo) | Dedotto, mai eseguito |
| 7 | Pilastro sustainability, test strategy dedicata | Bassa priorità |

**Non aggiungere altro senza un motivo verificato.**

## ⚠️ Cosa NON è ancora verificato

- Chiusura automatica di un issue `ci-alarm` (dopo A2)
- Arrivo della notifica dell'issue #7 sul telefono dell'owner
- Hook in una sessione Claude Code reale, su Windows e macOS (TD-002)
- Controllo delle ancore su macOS; heading setext e link in stile reference non gestiti
- Sparse-checkout per escludere `executive/` sui fork reali

## 🔗 Riferimenti

[README.md](./README.md) · [LOCAL_ACTIONS.md](./LOCAL_ACTIONS.md) · [HEALTH.md](./HEALTH.md) · [SELF_IMPROVEMENT_LOG.md](./SELF_IMPROVEMENT_LOG.md) · [TECHNICAL_DEBT_LEDGER.md](./TECHNICAL_DEBT_LEDGER.md) · [ADOPTION_GUIDE.md](./ADOPTION_GUIDE.md)
