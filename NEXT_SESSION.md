# Handover — Prossima Sessione

**Ultima sessione**: 2026-12-03 · **Da sovrascrivere** a fine di ogni sessione futura (`7_COLLABORATION` Area A) — non è un log che cresce, è lo stato attuale.

---

## 🎯 Primo task esplicito per la prossima sessione

0. **Riattivare il workflow CI** (stato `disabled_inactivity` da novembre: nessun check gira, nemmeno sulle PR) — [LOCAL_ACTIONS.md](./LOCAL_ACTIONS.md) §3.
1. **Completare [LOCAL_ACTIONS.md](./LOCAL_ACTIONS.md)** — azioni dell'audit 2026-12-03 che una sessione cloud non poteva fare: conservare ADR-014/015 nel repo privato, decidere sulla storia pubblica, creare il secret `LEAK_DENYLIST`, attivare le notifiche dei workflow falliti, test live degli hook, primo tag.
2. **Verificare che il job CI `secret-scan` (gitleaks) sia verde** sulla PR dell'audit: mai eseguito prima, nemmeno in locale.
3. **Riaprire il loop di auto-miglioramento**: il log era fermo da 90 giorni. Almeno una voce reale dopo la prossima sessione di lavoro su un fork.

---

## 📋 Backlog — cosa manca, in ordine di priorità onesta

| # | Cosa | Stato |
|---|---|---|
| 1 | Azioni locali dell'audit 2026-12-03 | Aperto — [LOCAL_ACTIONS.md](./LOCAL_ACTIONS.md) |
| 2 | Notifica dell'allarme staleness che raggiunga davvero l'owner | Aperto — dipende dalle impostazioni GitHub, non dal repo |
| 3 | Validazione esterna ([HEALTH.md](./HEALTH.md) dim. 7, 2/10) | Non manifatturabile — richiede adozione fuori dall'owner |
| 4 | `SPEC_TEMPLATE.md` usato su altre 2 occasioni reali (dim. 6) | Aperto |
| 5 | Elephant-Goldfish come revisore a occhi freschi (self-audit, tier CRITICO) | Da provare — 3 usi, poi tenere o togliere |
| 6 | Percorso B di `ADOPTION_GUIDE.md` (progetto nuovo) | Dedotto, mai eseguito |
| 7 | Pilastro sustainability, test strategy dedicata | Bassa priorità, nessuna pressione reale |

**Non aggiungere altro senza un motivo verificato.**

---

## ✅ Cosa è stato fatto (2026-12-03, sessione "audit esterno")

- Audit completo con voti per settore → incidente #16 in [SELF_IMPROVEMENT_LOG.md](./SELF_IMPROVEMENT_LOG.md)
- ADR-014/015 rimossi (dati di infrastruttura privata in repo pubblico)
- TD-001 chiuso: Check 5 denylist in `check_consistency.sh`, gitleaks in CI
- Hook git estesi e resi robusti (`$CLAUDE_PROJECT_DIR`, data portabile) + `scripts/test_hooks.sh` (64 test, verdi)
- Dimagrimento: README 497 → 118 righe, `HEALTH.md` (ex BENCHMARK + SELF_AUDIT), `QUICK_LIGHT.md`, `4_AI_AGENT` v1.8 con disciplina di implementazione
- Voto composito rivisto 7.1 → 6.7/10 (governance e loop di verifica al ribasso)

## ⚠️ Cosa NON è ancora verificato

- gitleaks: configurato, mai eseguito (prima esecuzione = CI della PR)
- Hook nuovi: verificati solo con pipe-test, non in una sessione Claude Code reale
- Fallback BSD della data: mai eseguito su macOS
- Sparse-checkout per escludere `executive/`: verificato in un submodule di prova, non sui fork reali

## 🔗 Riferimenti

[README.md](./README.md) · [LOCAL_ACTIONS.md](./LOCAL_ACTIONS.md) · [HEALTH.md](./HEALTH.md) · [SELF_IMPROVEMENT_LOG.md](./SELF_IMPROVEMENT_LOG.md) · [ADR-006.md](./ADR-006.md) · [ADOPTION_GUIDE.md](./ADOPTION_GUIDE.md)
