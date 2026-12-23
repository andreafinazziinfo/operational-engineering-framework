# Azioni locali — dopo l'audit 2026-12-03

**Cosa è**: le azioni dell'audit che una sessione cloud non può fare, perché servono il tuo PC, le impostazioni GitHub o una decisione irreversibile tua. Tutto il resto è già su `main` (PR #1 e la PR che porta l'allarme CI, la release e `README.en.md`).
**Quando cancellarlo**: quando tutte le caselle sono spuntate. Non è un artefatto permanente del manuale.
**Ordine consigliato**: A dal telefono (15 min), poi B dal PC (circa 1 ora e mezza in totale).

---

## Già fatto (2026-12-03)

- [x] CI riattivata (era `disabled_inactivity` da novembre); primo run verde su coerenza, staleness e gitleaks
- [x] gitleaks: storia completa scansionata, nessun segreto
- [x] Workflow Release, allarme `ci-alarm`, Actions fissate a SHA, `README.en.md` — su `main` (PR #3)
- [x] Prima release `v1.7.0` creata (2026-12-03)

---

## A. Dal telefono (app GitHub o browser)

### A1. Pulizia branch (2 min)
- [ ] Cancellare `audit/fase-0-1`, `audit/fase-3-ci`, `fix/ci-to-main`, `audit/self-audit-2026-q4`, `docs/handover-2026-12-06` e `dependabot/github_actions/actions/checkout-7.0.1` (contenuto già su `main`). Dopo il merge anche `fix/td-003-anchor-check`, `docs/td-005-standard-loading`, `docs/audit-13-cosmetics`, `docs/handover-2026-12-22`. Dall'app: repo → Branches → cestino (la sessione cloud non può)

### A1b. Unire le 2 PR di Dependabot
- [x] **Fatto 2026-12-05**, CI verde su `main` dopo il merge. Merge della PR **#4** (`actions/checkout` 4.4.0 → 7.0.1) e della **#5** (`gitleaks-action` 2.3.9 → 3.0.0). Le versioni attuali girano su Node 20, che secondo il README di gitleaks-action GitHub ha rimosso dai runner a settembre 2026. Verificato il 2026-12-04: nessuna modifica incompatibile per questo repo (v3 cambia solo il runtime; v7 blocca solo `pull_request_target`/`workflow_run`, che qui non si usano), CI verde su entrambe

### A2. Secret per il controllo dei nomi (5 min)
- [ ] Settings → Secrets and variables → Actions → New repository secret, nome `LEAK_DENYLIST`, valore: un termine per riga (nomi dei tuoi progetti, host, provider, luoghi che non devono finire nel manuale). Senza secret il Check 5 fa **fallire la CI di `main`** (dal 2026-12-05; nelle pull_request resta SKIP, dichiarato nella riga RISULTATO).
- [ ] Subito dopo: Actions → **Manual consistency check** → Run workflow (branch `main`). La CI torna verde e il job `alarm` **chiude da solo l'issue #7** (la chiude solo quando passa anche il controllo settimanale, che il lancio manuale esegue). Se non si chiude, è un bug dell'allarme: dillo alla prossima sessione cloud

### A3. Notifiche (3 min)
- [ ] Nell'app GitHub: Settings → Notifications → attive le push per **Assigned** (l'allarme `ci-alarm` arriva come issue assegnato a te, [doc](https://docs.github.com/en/subscriptions-and-notifications/get-started/configuring-notifications))
- [ ] Il primo issue `ci-alarm` reale è la **#7** (2026-12-06, assegnata a te, causa: secret mancante): ti è arrivata la notifica sul telefono? Se no, controlla le impostazioni sopra

### A4. Prima release (5 min)
- [x] Fatta: `v1.7.0` (2026-12-03). Per le prossime: Actions → **Release** → Run workflow, `version` = la nuova versione (es. `v1.8.0`). Il workflow riesegue i check e crea tag e release con le note del CHANGELOG. L'app permette di lanciare i workflow ([changelog GitHub](https://github.blog/changelog/2024-07-30-run-workflows-set-as-workflow_dispatch-manually)); se non mostra il campo `version`, usa il browser del telefono in modalità desktop

### A6. Release `v1.7.1` (3 min, dopo A2 e il merge delle PR #9, #10, #11 e di quella di handover)
- [ ] Actions → **Release** → Run workflow, `version` = `v1.7.1`. Senza il secret di A2 il workflow fallisce sul Check 5

### A5. Decisione sulla storia pubblica (decisione irreversibile)
ADR-014 e ADR-015 non sono più nel repo ma restano leggibili nella storia git pubblica.

| Opzione | Cosa comporta |
|---|---|
| **A. Considerarli già pubblici** (consigliata) | Nessuna riscrittura. Mitighi alla fonte: riattivi il sensore syscall appena il kernel è supportato, cambi la porta di ingestione esposta, verifichi che non sia raggiungibile da internet |
| **B. Riscrivere la storia** (`git filter-repo`, poi force push) | Irreversibile. Cambia gli hash di tutti i commit dal 2026-11-14: i submodule dei fork vanno ri-pinnati. Copie già clonate o in cache restano |

- [ ] Decisione presa: A / B (se B: va fatta dal PC, chiedi una sessione dedicata)

---

## B. Dal PC (Windows 11)

Prerequisiti, una volta sola, in PowerShell:

```powershell
winget install Git.Git        # include Git Bash: gli hook sono script bash
winget install jqlang.jq      # gli hook leggono il JSON di Claude Code con jq
```

Poi, da **Git Bash**, aggiorna il clone: `git pull`.

### B1. ADR-014 e ADR-015 nel repo privato dell'infrastruttura (5 min)
Da Git Bash, nella root del repo privato:

```bash
mkdir -p docs/adr
git -C <path-di-questo-repo> show 52b2d2a:ADR-014.md > docs/adr/ADR-014.md
git -C <path-di-questo-repo> show 52b2d2a:ADR-015.md > docs/adr/ADR-015.md
git add docs/adr && git commit -m "docs: import ADR-014/015 from the public manual"
```

- [ ] ADR copiati e committati
- [ ] Verificato su GitHub che quel repo sia **privato**

### B2. Denylist locale (2 min)
- [ ] Creare il file `.leak-denylist` nella root di questo repo con gli stessi termini del secret (è in `.gitignore`, non finisce mai su GitHub)
- [ ] `bash scripts/check_consistency.sh` → il Check 5 deve dire "OK", non "SKIP"

### B3. Test degli hook (20 min)
- [ ] Da Git Bash: `bash scripts/test_hooks.sh` → deve dare `Passati: 64 · Falliti: 0`. È la prima volta che girano su Windows: se fallisce, copia l'output in una sessione Claude
- [ ] In una sessione Claude Code su questo repo: `/hooks` per ricaricarli, modifica un file a caso e chiedi a Claude di fare `git restore <file>` → deve chiederti conferma
- [ ] Su working tree pulito, chiedi `git stash drop` → deve chiedere conferma lo stesso (classe nuova)
- [ ] Avvia Claude Code da una sottocartella del repo → gli hook devono partire comunque (`$CLAUDE_PROJECT_DIR`; mai verificato su Windows)

### B4. Aggiornare i 2 fork (20 min)
I nomi dei due progetti non sono scritti nel manuale (Pilastro 8), quindi una sessione cloud non può sapere quali sono. Due strade: dire alla sessione cloud i due nomi, così apre lei una PR per ciascuno, oppure farlo a mano. In ognuno dei due progetti che usano il manuale come submodule:

```bash
git -C docs/framework fetch --tags
git -C docs/framework checkout v1.7.1   # o v1.7.0 se la release A6 non è ancora fatta
git add docs/framework && git commit -m "chore: pin framework to the latest release"
```

- [ ] Fork 1 aggiornato · [ ] Fork 2 aggiornato
- [ ] In `.claude/settings.json` di ciascun fork, i `command` degli hook diventano `bash "$CLAUDE_PROJECT_DIR"/docs/framework/.claude/hooks/<nome>.sh`
- [ ] Facoltativo: nei fork tecnici, escludere `executive/` con lo sparse-checkout descritto in `ADOPTION_GUIDE.md`

### B5. Elephant-Goldfish come revisore esterno (30 min, prova)
Elephant-Goldfish è un plugin Claude Code di revisione "a occhi freschi" (repo GitHub `google/elephant-goldfish-model`).

In un terminale con Claude Code installato:

```bash
claude plugin marketplace add google/elephant-goldfish-model
claude plugin install egm@egm
```

- [ ] `/egm:egm-review ADR-006.md` — revisione a occhi freschi di una decisione già presa
- [ ] `/egm:egm-review HEALTH.md` — vale come self-audit trimestrale (quello di ottobre è stato saltato)
- [ ] Dopo 3 usi: ha trovato qualcosa che non sapevi? Se no, `claude plugin uninstall egm@egm` e annota l'esito in `SELF_IMPROVEMENT_LOG.md`

Karpathy-skills **non** va installata: i suoi 4 principi sono già in `4_AI_AGENT_FRAMEWORK.md` (sezione "Disciplina di implementazione").

### B6. Ripartire con il log (continuo)
- [ ] Dopo la prossima sessione di lavoro reale su un fork, aggiungere una voce a `SELF_IMPROVEMENT_LOG.md`. È l'unica cosa che tiene verde il controllo di inattività, e insieme all'uso reale di `SPEC_TEMPLATE.md` è quella che alza davvero i voti in `HEALTH.md`
