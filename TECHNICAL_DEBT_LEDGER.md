# Technical Debt Ledger

Registro condiviso dei compromessi architetturali e delle scorciatoie prese sotto pressione, e dell'attrito di collaborazione/tooling ricorrente.
**Governato da**: `3_OPERATIONS` Area C (Architetturale) · `7_COLLABORATION` Area E (Collaborazione/Tooling) · **Aggiornato da**: umani e agenti AI (`4_AI_AGENT` Sezione D)
**Ultima revisione**: 2026-12-22

| ID | Categoria | Descrizione | Impatto | Trigger revisione | Owner | Data |
|----|-----------|-------------|---------|-------------------|-------|------|
| TD-001 | Architetturale | `check_consistency.sh` non ha un check meccanico per riferimenti a progetti/fork specifici (regola Pilastro 8, "zero riferimenti a progetti specifici") — violazione trovata solo perché l'owner l'ha chiesto esplicitamente ([SELF_IMPROVEMENT_LOG.md](./SELF_IMPROVEMENT_LOG.md) #12), non da verifica automatica | Medio | Se il pattern si ripresenta una seconda volta (non costruire un check ora solo perché notato una volta, regola anti-over-building) — **trigger scattato 2026-11-14** (ADR-014/015), **chiuso 2026-12-03**: Check 5 in `check_consistency.sh` con denylist fuori dal repo (secret CI `LEAK_DENYLIST` o `.leak-denylist` locale gitignored), [SELF_IMPROVEMENT_LOG.md](./SELF_IMPROVEMENT_LOG.md) #16 | owner | 2026-09-04 |
| TD-002 | Collaborazione/Tooling | Gli hook (`.claude/hooks/`) non sono mai stati verificati in una sessione Claude Code reale (solo pipe-test, `scripts/test_hooks.sh`) né su Windows/macOS (fallback BSD di `date` mai eseguito) | Medio | Alla prima sessione reale su un fork consumer, o prima di dichiarare gli hook "verificati" in HEALTH.md dim. 3 | owner | 2026-12-05 |
| TD-003 | Architetturale | Check 1 di `check_consistency.sh` ignora le ancore dei link (`sed 's/#.*//'`): un link con ancora errata passa | Basso — **chiuso 2026-12-22** (PR #9): il Check 1 verifica le ancore. Scelta anticipata rispetto al trigger su richiesta dell'owner | Il primo link con ancora errata scoperto a mano (non costruire il check prima, regola anti-over-building) | owner | 2026-12-05 |
| TD-004 | Collaborazione/Tooling | Il secret CI `LEAK_DENYLIST` non esiste: Check 5 non è attivo in CI e, da 2026-12-05, fa fallire la CI di `main` finché manca | Alto | Subito: azione A2 in [LOCAL_ACTIONS.md](./LOCAL_ACTIONS.md) (solo l'owner può creare il secret) | owner | 2026-12-05 |
| TD-005 | Architetturale | `1_DESIGN_FRAMEWORK.md` va caricato intero (214 righe) per usare i soli Pilastri 1-2 (circa 55 righe utili) nel tier STANDARD | Basso — **chiuso 2026-12-22** (PR #10): `4_AI_AGENT` v1.9 sez. B indica cosa leggere | Se il peso di caricamento STANDARD risulta un problema in un task reale: estrarre i Pilastri 1-2 o indicare gli intervalli di riga in `4_AI_AGENT` B | owner | 2026-12-05 |

## Regole

- Ogni voce deve avere **trigger di revisione** (data o evento), non solo "da fare prima o poi".
- **Categoria**: **Architetturale** (scorciatoia di design/codice, `3_OPERATIONS` C) | **Collaborazione/Tooling** (attrito di sessione, delega, verifica, permessi ricorrente ≥ 2 volte, `7_COLLABORATION` Area E).
- Impatto: **Alto** | **Medio** | **Basso**.
- Voci da idempotency Pilastro 5 non soddisfatte (< 4/6 soglie): impatto minimo **Medio**, trigger prima del prossimo deploy critico.
- Revisione periodica obbligatoria: **ogni 30 giorni** o all'inizio di ogni sprint (vedi `3_OPERATIONS` Area C).

## Esempio

| ID | Categoria | Descrizione | Impatto | Trigger revisione | Owner | Data |
|----|-----------|-------------|---------|-------------------|-------|------|
| TD-001 | Architetturale | Skip integration test su modulo X | Medio | Prima del prossimo release major | @owner | YYYY-MM-DD |
| TD-002 | Collaborazione/Tooling | `git worktree remove` dimenticato post-cd, worktree orfani accumulati | Basso | Prossima sessione che tocca lo stesso repo | @owner | YYYY-MM-DD |
