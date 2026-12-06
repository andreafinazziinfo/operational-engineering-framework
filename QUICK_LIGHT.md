# QUICK LIGHT — Task Piccolo in Una Pagina

**Scopo**: cosa fare su un task **LIGHT** (fix piccolo, reversibile) **senza caricare il resto del manuale**. Fonti canoniche: [4_AI_AGENT](./4_AI_AGENT_FRAMEWORK.md) sez. A · [2_EXECUTION](./2_EXECUTION_FRAMEWORK.md) Fasi B e D · [DEFINITION_OF_DONE](./DEFINITION_OF_DONE.md). Se questa pagina e le fonti divergono, vincono le fonti.

---

## 1. È davvero LIGHT? (tutti veri)

La definizione di LIGHT è quella di [4_AI_AGENT](./4_AI_AGENT_FRAMEWORK.md) sez. A (< 2 h, nessun tocco a security / denaro / dati prod): non se ne dà qui una alternativa. Le condizioni sotto sono **condizioni in più per restare in questa pagina** senza caricare altro:

- [ ] Rispetta la definizione LIGHT di `4_AI_AGENT` sez. A
- [ ] **Reversibile** con un revert (nessuna migrazione dati, nessun cambio di schema/contratto API)
- [ ] **Nessun** tocco a credenziali, infra condivisa
- [ ] Nessuna decisione architetturale (se serve un ADR, non è LIGHT)
- [ ] Codebase già noto (se è la prima volta su un legacy: serve prima `5_BROWNFIELD` ASSESSMENT)

Un solo "no" → non resti in questa pagina (carica il tier superiore). In dubbio, **dichiara l'incertezza e scegli il tier più alto**: mai assumere quello più leggero.

## 2. Passi

1. **Dichiara l'intento in una riga**: `LIGHT · greenfield/brownfield · cosa tocco · cosa NON applico e perché`.
2. **Sapere come verificare prima di scrivere**: quale test esistente o nuovo dimostra che il fix funziona (`2_EXECUTION` B).
3. **Modifica minima**: cambia solo ciò che il task richiede, nessun refactor opportunistico ([disciplina di implementazione](./4_AI_AGENT_FRAMEWORK.md)).
4. **Review Gate minimo** (`2_EXECUTION` D): linter/type-checker senza errori bloccanti · rileggi il diff riga per riga · diff **≤ 400 righe**.
5. **Esegui i test pertinenti** e annota pass/fail.
6. **Trace** a fine task (formato in `4_AI_AGENT` D), anche in una riga: `Task | tier | test | checklist saltate | debito`.

## 3. DoD LIGHT (sintesi da [DEFINITION_OF_DONE.md](./DEFINITION_OF_DONE.md))

- [ ] Test pertinenti eseguiti (o N/A documentato per solo-docs)
- [ ] Lint + diff letto
- [ ] Execution trace prodotto
- [ ] Nessun debito nascosto (o voce in [TECHNICAL_DEBT_LEDGER.md](./TECHNICAL_DEBT_LEDGER.md))

## 4. Quando salire a STANDARD o CRITICO

Fermati, **ridichiara il tier** e carica i file del tier superiore se, durante il lavoro:

| Segnale | Sali a |
|---------|--------|
| Superi **2 h** o il fix diventa un modulo persistente | STANDARD (`1_DESIGN` pilastri 1–2 + `2_EXECUTION`) |
| Il diff supera **400 righe** o tocca più moduli | STANDARD (split o design) |
| Serve una decisione architetturale reversibile a fatica | STANDARD con ADR |
| Emergono security, credenziali, dati prod, denaro, infra condivisa | **CRITICO** — stop e conferma umana (`4_AI_AGENT` E) |
| Scopri codice legacy sconosciuto o un rewrite cross-language | `5_BROWNFIELD` ASSESSMENT |

Il re-classify verso CRITICO è un **escalation trigger**: non proseguire senza conferma.

## 5. Se sei un agente AI

Su LIGHT non serve caricare `7_COLLABORATION` per ogni task (cadenza per-sessione). Se il task è ambiguo e basso rischio, scegli l'interpretazione più ragionevole, **dichiarala** e procedi; blocca solo se l'ambiguità cambia il tier.
