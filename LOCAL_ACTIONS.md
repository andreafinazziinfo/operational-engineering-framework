# Azioni locali — dopo l'audit 2026-12-03

**Cosa è**: le azioni dell'audit che non si possono fare da una sessione cloud, perché servono il tuo computer, le impostazioni GitHub o una decisione irreversibile tua. Il resto è nella PR che ha aggiunto questo file.
**Quando cancellarlo**: quando tutte le caselle sono spuntate. Non è un artefatto permanente del manuale.

---

## 1. Spostare ADR-014 e ADR-015 nel repo privato (5 min)

Sono stati rimossi da questo repo, ma il contenuto è intatto nella storia git. Dalla root del repo privato dell'infrastruttura:

```bash
git -C <path-di-questo-repo> show 52b2d2a:ADR-014.md > docs/adr/ADR-014.md
git -C <path-di-questo-repo> show 52b2d2a:ADR-015.md > docs/adr/ADR-015.md
```

- [ ] ADR copiati e committati nel repo privato
- [ ] Verificato che quel repo sia davvero privato

## 2. Decidere sulla storia pubblica (decisione irreversibile)

I due file restano leggibili nella storia di questo repo pubblico. Due strade:

| Opzione | Cosa comporta |
|---|---|
| **A. Considerarli già pubblici** (consigliata) | Nessuna riscrittura. Mitighi alla fonte: riattivi il sensore syscall appena il kernel è supportato, cambi la porta di ingestione esposta, verifichi che non siano raggiungibili da internet |
| **B. Riscrivere la storia** (`git filter-repo --path ADR-014.md --path ADR-015.md --invert-paths`, poi force push) | Irreversibile. Cambia gli hash di tutti i commit dal 2026-11-14: i submodule dei fork puntano a commit che non esistono più e vanno ri-pinnati. Copie già clonate o in cache restano |

- [ ] Decisione presa: A / B

## 3. Configurare GitHub (10 min)

- [x] **Riattivare la CI — prima di tutto il resto.** *(fatto 2026-12-03 dalla sessione cloud su tua richiesta; primo run sulla PR verde su tutti e 3 i job.)* Il workflow "Manual consistency check" è in stato `disabled_inactivity`: GitHub lo ha spento dopo 6 fallimenti settimanali del job staleness (5 ottobre → 9 novembre). Da allora nessun push, nemmeno quelli del 14 novembre, e nemmeno la PR dell'audit, ha fatto girare un check. Riattivalo da Actions → "Manual consistency check" → **Enable workflow**, poi rilancia i job della PR (o un push vuoto sul branch).
- [ ] **Secret `LEAK_DENYLIST`** (Settings → Secrets and variables → Actions): un termine per riga — nomi di progetti, host, provider, luoghi che non devono comparire nel manuale. Senza secret il Check 5 va in SKIP in CI.
- [ ] **File locale `.leak-denylist`** con gli stessi termini (è in `.gitignore`), così il check gira anche sul tuo computer e nell'hook post-edit.
- [ ] **Notifica dell'allarme**: quando un job fallisce su `main`, la CI apre un issue con label `ci-alarm` assegnato a te (le assegnazioni sono tra le cause di push di GitHub Mobile, [doc](https://docs.github.com/en/subscriptions-and-notifications/get-started/configuring-notifications)). Verifica di ricevere la notifica del primo issue `ci-alarm`, e che le push per le assegnazioni siano attive nell'app.
- [x] Al primo run della PR, controllare che il job `secret-scan` (gitleaks) sia verde *(verde il 2026-12-03, storia completa scansionata)*.

## 4. Test live degli hook (15 min)

I test automatici (`scripts/test_hooks.sh`, 64 casi) verificano la logica, non che Claude Code attivi davvero gli hook.

- [ ] In una sessione Claude Code su questo repo: `/hooks` per ricaricare, poi sporca un file e chiedi `git restore <file>` → deve comparire la richiesta di conferma
- [ ] Chiedi `git stash drop` su working tree pulito → deve chiedere conferma comunque (classe nuova)
- [ ] Avvia la sessione da una sottocartella → gli hook devono partire lo stesso (`$CLAUDE_PROJECT_DIR`)
- [ ] Su macOS, se lo usi: `bash scripts/test_hooks.sh` (la data ora ha il fallback BSD, mai provato su un Mac vero)

## 5. Release e fork (20 min, dopo il merge)

- [ ] Creare il primo tag e una release, così i fork pinnano un tag e non un commit nudo (`ADR-006.md`): Actions → Release → Run workflow, version = `v1.7.0`. Il workflow esegue prima i check, poi crea tag e release con le note dalla prima sezione di `CHANGELOG.md`. Da GitHub Mobile il lancio manuale dei workflow `workflow_dispatch` è supportato dalla vista Workflow ([changelog GitHub](https://github.blog/changelog/2024-07-30-run-workflows-set-as-workflow_dispatch-manually)); che l'app permetta di inserire l'input `version` non risulta dalla documentazione consultata, se manca usa il browser.
- [ ] Nei 2 fork: aggiornare il submodule al tag e i `command` in `.claude/settings.json` a `bash "$CLAUDE_PROJECT_DIR"/docs/framework/.claude/hooks/...`
- [ ] Nei fork tecnici, opzionale: escludere `executive/` con sparse-checkout (comando verificato in `ADOPTION_GUIDE.md`)

## 6. Elephant-Goldfish come revisore esterno (30 min, prova)

Installazione a livello utente, non nel repo:

```bash
claude plugin marketplace add google/elephant-goldfish-model
claude plugin install egm@egm
```

- [ ] `/egm:egm-review ADR-006.md` — revisione a occhi freschi di una decisione già presa
- [ ] `/egm:egm-review HEALTH.md` come self-audit trimestrale (quello di ottobre è stato saltato)
- [ ] Dopo 3 usi: ha trovato qualcosa che non sapevi? Se no, disinstallalo (`claude plugin uninstall egm@egm`) e annota l'esito in `SELF_IMPROVEMENT_LOG.md`

Karpathy-skills **non** va installata: i suoi 4 principi sono già condensati in `4_AI_AGENT_FRAMEWORK.md` (sezione "Disciplina di implementazione").

## 7. Ripartire con il log

- [ ] Aggiungere almeno una voce a `SELF_IMPROVEMENT_LOG.md` dopo la prossima sessione di lavoro reale su un fork: il check staleness torna verde solo così
