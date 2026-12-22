# HEALTH — Stato di Salute del Manuale

**Artefatto**: trasversale (non un framework numerato) · **Owner**: owner manuale
**Ultima revisione**: 2026-12-05 (quinta revisione — self-audit 2026-Q4, revisore esterno) · self-audit precedente 2026-07-24 + addenda 2026-09-04 · **Prossima revisione**: trimestrale (`0_META` Area C)

Unisce due misure **diverse per design** (ex file separati di benchmark esterno e self-audit, unificati per ridurre la sovrapposizione tra file meta):

| Parte | Domanda | Limite |
|-------|---------|--------|
| **1. Confronto esterno** | Il manuale regge il confronto con framework esterni reali (verificati online, non a memoria)? | Voto 0–10, onesto: composito **5.7/10** (51/90, revisore esterno 2026-12-05; il 6.7 precedente era autovalutato) |
| **2. Self-audit interno** | Il manuale rispetta **le proprie regole** (9 pilastri applicati a sé stesso)? | Autoreferenziale per costruzione: un 5/5 dice solo che è coerente con sé stesso |

La separazione evita il pattern che [7_COLLABORATION](./7_COLLABORATION_FRAMEWORK.md) Area D chiama Goodhart's Law: ottimizzare il proxy (il proprio checklist) invece dell'obiettivo (essere davvero un buon framework). Distinto da [FRAMEWORK_MATURITY.md](./FRAMEWORK_MATURITY.md), che misura l'**adozione di un progetto** sul manuale (scala 0–5).

---

## Parte 1 — Confronto esterno

### Framework comparati (fonti verificate, 2026-09-04)

| Framework | Cosa è | Rilevanza |
|---|---|---|
| **BMAD-METHOD** | Multi-agente open-source (MIT, v6): persone nominate (Analyst, PM, Architect, Dev, QA) che si passano artefatti durevoli PRD → architecture → epics → stories | Comparabile più diretto: "chi fa cosa e cosa consegna", opposto e complementare al nostro "cosa deve essere vero prima di procedere" |
| **Spec-Driven Development 2026** | GitHub Spec Kit, AWS Kiro, Google Antigravity, OpenSpec, Tessl: spec strutturato prima, l'agente implementa contro quello | Evidenzia il gap sugli artefatti implementabili |
| **AWS / Google Cloud Well-Architected** | 6 pilastri (incl. **sustainability**); Google allineato a SRE, DORA, FinOps, SAIF | Qualità architetturale in prosa qualitativa, senza soglie numeriche; confermano l'assenza di un pilastro sustainability da noi |
| **Anthropic — "Building Effective Agents"** | Le implementazioni migliori usano pattern semplici e componibili; ridurre l'astrazione verso produzione | Fonte primaria per il rischio "downgrade" nella governance |

### Rubric a 9 dimensioni (voto esterno, **0–10**)

Scala passata da 0–5 a 0–10 il 2026-09-04 su richiesta owner: non è un ×2, ogni dimensione è stata ripensata ed è uscita leggermente più severa. 9–10 = pari o sopra il miglior comparabile verificato; 6–8 = impianto solido, esecuzione/verifica incompleta; 3–5 = meccanismo esiste, non provato; 0–2 = assente o non manifatturabile in una sessione. Non è un tetto: un voto va rivisto in basso se emerge un comparabile migliore.

| # | Dimensione | Voto | Nota |
|---|---|:---:|---|
| 1 | Copertura ciclo di vita (strategy→ops→brownfield) | 8/10 | **2026-12-05, da 9**: 25% di `executive/` sono template mai esercitati da un'organizzazione; vedi Parte 2. Prima: Più completo di AWS Well-Architected su questo asse; sustainability e test strategy restano gap minori dichiarati |
| 2 | Verificabilità (checklist + soglie quantitative) | 7/10 | **2026-12-05, da 9**: enforcement meccanico solo su link, versioni, copertura skill, staleness, denylist; Check 5 non attivo senza secret; vedi Parte 2. Prima: Punto di forza reale vs prosa AWS/Google; ma le soglie sono verificate a mano (self-report), non da enforcement automatico |
| 3 | Protocollo esecuzione agente AI (intent/trace/escalation) | **7/10** | **2026-12-05, da 9**: hook verificati solo via pipe-test, non in sessione reale; LIGHT definito in 3 modi e skill divergente su CRITICO (corretti); vedi Parte 2. Prima: Gap "nessun enforcement deterministico" **chiuso** da [ADR-005](./ADR-005.md): 3 Hooks Claude Code, 2 verificati dal vivo (blocco git distruttivo, check post-edit), 1 solo via pipe-test. Non 10: un solo agente generalista, nessun ruolo specializzato (BMAD) |
| 4 | Governance del manuale stesso | **5/10** | **2026-12-05, da 6**: self-audit di ottobre saltato 42 giorni senza allarme, storia git non bonificata; vedi Parte 2. Prima: **2026-12-03, da 9**: la violazione si è ripetuta (ADR-014/015, infrastruttura privata pubblicata il 2026-11-14, fuori da CHANGELOG/README), rilevata da un audit esterno e non dal manuale — [SELF_IMPROVEMENT_LOG.md](./SELF_IMPROVEMENT_LOG.md) #16. Ora c'è un check automatico (Check 5, TD-001 chiuso): risale solo dopo che avrà intercettato davvero un caso. Prima: L'audit dogfooding ha trovato la violazione della regola Pilastro 8 ("zero riferimenti a progetti specifici") in 9 file, per un tempo indefinito, rilevata solo perché l'owner l'ha chiesto — non da `check_consistency.sh` ([TD-001](./TECHNICAL_DEBT_LEDGER.md)). La governance corregge quando qualcuno guarda, non ancora da sola |
| 5 | Igiene collaborazione/sessione multi-agente | **7/10** | **2026-12-05, da 8**: provata solo con owner + agente, dogfooding imperfetto; vedi Parte 2. Prima: Prima evidenza multi-sessione: 2 sessioni delegate in parallelo su repo diversi → 2 incidenti concreti (Area B comando mutante su working tree condivisa; Area D trust boundary, un falso allarme corretto). Non 9–10: incidenti della sessione coordinatrice, non un team reale |
| 6 | Generazione artefatti implementabili (PRD/spec/stories) | 5/10 | Prima prova d'uso: [HOOKS_ENFORCEMENT_PLAN.md](./HOOKS_ENFORCEMENT_PLAN.md) ha compilato 4 unità in formato [SPEC_TEMPLATE.md](./SPEC_TEMPLATE.md), eseguite fino a Done. 1 di ≥ 3 occasioni richieste |
| 7 | Validazione esterna / adozione reale | 2/10 | Nessuna adozione fuori dall'owner (a parte il segnale debole dei 2 fork) |
| 8 | Allineamento a semplicità raccomandata (Anthropic) | 6/10 | **2026-12-05, da 7**: ~17% dei .md è meta-documentazione sul manuale; vedi Parte 2. Prima: Gli Hooks seguono il pattern raccomandato (regole imposte → Hooks, non più logica nella Skill); la superficie di file però è cresciuta — 7 per la direzione, non per la quantità |
| 9 | Loop di verifica efficacia (previene problemi reali o è overhead?) | **4/10** | **2026-12-05, da 5**: 15 voci su 16 nella stessa data, allarme staleness spento dal rimedio (Goodhart); vedi Parte 2. Prima: **2026-12-03, da 6**: log fermo 90 giorni, allarme `staleness-check` rosso senza che nessuno agisse, self-audit di ottobre saltato. Il circuit breaker scatta ma non raggiunge nessuno. Prima: [ADR-006](./ADR-006.md) non solo deciso ma **eseguito e mergiato su 2 progetti reali**, con 4 incidenti trovati e corretti in esecuzione (#11–#14 in [SELF_IMPROVEMENT_LOG.md](./SELF_IMPROVEMENT_LOG.md)). Non oltre 6: un solo giorno di osservazione, nessun trend |

**Voto composito ufficiale**: **5.7/10** (51/90), del revisore esterno del 2026-12-05 (scarto -1.0 dall'autovalutazione; vedi Parte 2). Il 6.7 precedente (60/90, 2026-12-03) era autovalutato. Storico: 6.3 → 6.9 → 7.1 (2026-09-04) → 6.7 → 5.7. Salito grazie a ADR-006 eseguito su 2 fork reali (dimensioni 5 e 9, evidenza multi-repo), non per giudizio più permissivo sulle altre.

### Come alzare ogni dimensione

| # | Dimensione (voto) | Cosa la alzerebbe |
|---|---|---|
| 1 | Copertura ciclo di vita (8) | Pilastro sustainability + test strategy dedicata (gap minori, mai prioritizzati) |
| 2 | Verificabilità (7) | Enforcement automatico delle soglie, non solo checklist manuale |
| 3 | Protocollo agente AI (7) | Verificare gli Hooks su altri 2–3 task reali (oggi 2 su 3 verificati dal vivo) |
| 4 | Governance (5) | Check 5 e CI attivi da 2026-12-03: risale quando intercettano un caso reale prima del merge, e ogni modifica passa da CHANGELOG + tag di release |
| 5 | Igiene collaborazione (7) | Un caso con più persone reali — non manifatturabile in sessione |
| 6 | Artefatti implementabili (5) | `SPEC_TEMPLATE.md` usato in altre 2+ occasioni reali indipendenti (oggi 1 di 3) |
| 7 | Validazione esterna (2) | Non manifatturabile — richiede adozione reale fuori dall'owner |
| 8 | Semplicità (6) | Osservare se l'uso sui fork consumer rivela file ridondanti da tagliare |
| 9 | Loop di verifica (4) | Log alimentato da sessioni reali e allarme staleness che raggiunge l'owner (notifica attiva), mai più `disabled_inactivity`. L'allarme ora apre un issue `ci-alarm`; il voto sale solo dopo un caso reale |

Le leve ancora costruibili (righe 3, 6, 9) non richiedono di costruire altro — Hooks e `SPEC_TEMPLATE.md` esistono — ma **uso ripetuto reale**: il framework è al punto in cui editare in isolamento rende meno che usarlo sui progetti consumer. La riga 7 è l'unica non manifatturabile dall'owner da solo.

### Cosa il manuale fa meglio dei comparabili

- Soglie quantitative per checklist — più verificabile di AWS/Google
- Governance esplicita del manuale stesso (`0_META`) — assente nei comparabili
- Copertura end-to-end unica: layer C-level (`6_STRATEGY`) + igiene collaborazione multi-sessione (`7_COLLABORATION`)

### Gap strutturali

1. ~~Generazione artefatti implementabili~~ — **battle-tested una prima volta** (2026-09-04): 4 unità reali eseguite fino a Done. 5/10 finché non capita altre 2 volte indipendenti.
2. **Validazione esterna** — mai adottato fuori dall'uso diretto dell'owner; unico gap non manifatturabile da solo.
3. ~~Loop di verifica efficacia~~ — **soglia multi-sessione superata** (2026-09-04): `SELF_IMPROVEMENT_LOG.md` ha voci da 2 sessioni distinte, inclusi 2 incidenti reali trovati e risolti dal loop. Non un trend consolidato.
4. ~~Verifica meccanica del self-audit~~ — **chiuso** (2026-09-04): [scripts/check_consistency.sh](./scripts/check_consistency.sh) testato su link rotti e versioni disallineate iniettati apposta. Resta da istituzionalizzarlo nel ciclo trimestrale.
5. ~~Nessun check meccanico per riferimenti a progetti specifici~~ — **chiuso** (2026-12-03): Check 5 denylist, dopo la seconda violazione ([SELF_IMPROVEMENT_LOG.md](./SELF_IMPROVEMENT_LOG.md) #16)

---

## Parte 2 — Self-audit interno

### Self-audit 2026-Q4 (2026-12-05, revisore esterno)

**Esito**: composito 5.7/10 (51/90) contro 6.7 autovalutato (scarto -1.0, Goodhart). Impianto coerente (tutti i check verdi) ma meno "enforced" di quanto dichiarato; non adatto a CRITICO senza supervisione umana attenta. Scadenza originale 2026-10-24 mancata di 42 giorni, senza allarme.

| # | Problema | Gravità | Stato |
|---|---|---|---|
| 1 | Check 5 passava "pulito" in SKIP in CI | Alta | Corretto in questa PR (FAIL su main senza denylist); il secret resta da creare: TD-004, LOCAL_ACTIONS A2 |
| 2 | Nome di progetto privato nella storia git pubblica | Alta | Aperto: LOCAL_ACTIONS A5 |
| 3 | Self-audit saltato senza segnale | Alta | Corretto in questa PR (Check 6, date 2027-03-05) |
| 4 | Skill divergente da AGENTS.md su CRITICO | Media-Alta | Corretto in questa PR (SKILL.md, Check 3) |
| 5 | Loop di auto-miglioramento sotto-alimentato | Media | Aperto: SELF_IMPROVEMENT_LOG #17, NEXT_SESSION |
| 6 | Tre definizioni di LIGHT | Media | Corretto in questa PR (canonica: `4_AI_AGENT` A) |
| 7 | Voto composito contraddittorio (7.1 / 6.7) | Media | Corretto in questa PR |
| 8 | Date di review scadute | Media | Corretto in questa PR |
| 9 | Working tree sporca, NEXT_SESSION non allineato | Media | Corretto in questa PR (NEXT_SESSION aggiornato) |
| 10 | Schema di versione del tag non definito | Media | Corretto in questa PR (`0_META` versioning) |
| 11 | Check 1 ignora le ancore dei link | Bassa | Corretto 2026-12-22 (PR #9): TD-003 chiuso |
| 12 | 1_DESIGN caricato intero per i Pilastri 1-2 | Bassa | Corretto 2026-12-22 (PR #10): TD-005 chiuso |
| 13 | Cosmetici/gergo (BENCHMARK.md, "Elephant-Goldfish") | Bassa | Corretto 2026-12-22 (PR #11) |

**Metodo**: sub-agent senza contesto di sessione, sola lettura, su copia in /tmp per le prove di mutazione. Comandi eseguiti: `check_consistency.sh` (anche con `INCLUDE_STALENESS_CHECK=1` e variante CI senza denylist), `test_hooks.sh` (64/64), `actionlint`, `git log`/`git diff --shortstat`, `wc`, `grep`. Link rotto, versione disallineata e termine di denylist iniettati: tutti rilevati.

**Non verificato**: fatti esterni (SHA pinnati, licenze, versioni BMAD, affermazioni AWS/Google; `gh api` rifiutato); esistenza di tag, PR e secret su GitHub; gitleaks (non installato); hook in sessione reale e fallback BSD di `date`; comportamento reale di un agente che segue AGENTS.md; copertura della denylist locale; job `alarm` mai esercitato.

Audit del 2026-07-24 (auditor: owner manuale) applicando i **9 Pilastri di `1_DESIGN`** al manuale stesso (`0_META` Area C), dopo l'introduzione del layer `6_STRATEGY`.

### Esito sintetico (2026-07-24)

| Area | Esito | Note |
|------|-------|------|
| Pre-Mortem | ✅ | Trigger trimestrale + circuit breaker esteso |
| ADR | ✅ | ADR-000, ADR-001, ADR-002 (strategy layer) |
| Blast Radius | ✅ | Alias file = nomi canonici · link executive corretti post-fix |
| Data Provenance | ✅ | Tabelle in Design, Execution, Operations, AI, Strategy |
| Idempotency | ✅ | Pilastro 5 · soglie 4/6 |
| Chaos Test | ✅ | Tier LIGHT + CRITICO non negoziabile |
| Circuit Breaker | ✅ | + maturity org + GO senza portfolio |
| Security | ✅ | Threat model · no secret negli esempi |
| Cost Model | ✅ | FinOps executive + Pilastro 9 Design |

**Maturity manuale (dogfooding)**: **5/5** · **Maturity org (repo come organizzazione)**: **4/5** (adozione reale dipende dal team).

### Gap rilevati e piano di miglioramento

| # | Gap | Severità | Azione | Stato |
|---|-----|----------|--------|-------|
| 1 | Link rotti in artefatti P2 (`../adr/`, path Pilastro 9 errato) | Alta | Correzione cross-link in `executive/` | ⚠️ Marcato eseguito ma non lo era: 11 link rimasti rotti in 4 file P2, corretti solo il 2026-09-04 (vedi addendum) |
| 2 | P2 assenti da `executive/README.md` | Media | Indice P2 aggiunto | ✅ |
| 3 | `0_META` non referenziava `6_STRATEGY` | Alta | v1.6 · flusso · RACI · calendar | ✅ |
| 4 | Discovery senza business case | Media | §2b business case | ✅ |
| 5 | Maturity solo per progetto | Media | Sezione org in FRAMEWORK_MATURITY | ✅ |
| 6 | Ops senza comms stakeholder | Media | Checklist Area A + template executive | ✅ |
| 7 | `4_AI_AGENT` senza strategy gate | Alta | v1.6 · loading · escalation | ✅ |
| 8 | README senza layer 6 | Media | README v2 con strategy | ✅ |
| 9 | Self-audit non persistito | Bassa | Questo documento | ✅ |
| 10 | `6_STRATEGY` indice P2 incompleto | Bassa | Riferimento `executive/README` P2 | ✅ |

Cross-consistency (post-miglioramento): 7 file `*_FRAMEWORK.md` allineati, mapping `4_AI_AGENT` con `6_STRATEGY`, versioni header + CHANGELOG allineate, nessun path a cartelle inesistenti, ADR-002 documenta la decisione, AGENTS.md aggiornato.

Raccomandazioni del trimestre: (1) un esempio compilato per PORTFOLIO e RISK; (2) valutare un badge maturity org dopo la prima adozione reale; (3) rivedere `RESPONSIBLE_AI_POLICY` se evolve l'EU AI Act.

### Addendum 2026-09-04 — introduzione `7_COLLABORATION`

Self-audit **delta** (9 Pilastri sul nuovo layer, non un audit completo — quello resta al 2026-10-24).

| Pilastro | Severità | Esito |
|---|---|---|
| Pre-Mortem | Alta | ✅ Rischio "lettera morta o conflitto con `4_AI_AGENT` §E" mitigato con sezione di confine esplicita |
| ADR | Bloccante | ✅ [ADR-003](./ADR-003.md) — Accettato, 4 alternative scartate |
| Blast Radius | Alta | ✅ Nessun escalation trigger duplicato/contraddetto (verificato riga per riga vs `4_AI_AGENT` §E) |
| Data Lineage | Alta | ✅ Tabella Data Provenance · nessun riferimento a progetti specifici |
| Idempotency | Alta | ✅ Soglie quantitative per ognuna delle 5 aree |
| Chaos Test | Alta | ✅ Soglie pensate per reggere sotto deadline (es. "0 worktree orfani") |
| Circuit Breaker | Bloccante | ✅ "Circuit Breaker della Collaborazione" dedicato, 5 segnali quantitativi |
| Security | Bloccante | ✅ Nessun segreto/nome progetto reale negli esempi |
| Cost Model | Media | ⚠️ Confronto costo-overhead vs costo-non-averlo non quantificato in v1.0 — da valutare alla prima revisione (nota di qualità, non debito architetturale: non in ledger) |

**Esito**: nessun pilastro Bloccante rosso. **Fuori scope** (segnalato, non deciso): sincronizzazione verso i fork consumer — oggi copie divergenti, non symlink (poi risolto da ADR-006).

### Addendum 2026-09-04 — 11 link rotti trovati e corretti

Un controllo automatico dei link ha trovato 11 link rotti pre-esistenti in 4 artefatti P2 (`RESPONSIBLE_AI_POLICY`, `VENDOR_SCORECARD`, `M&A_TECH_DD_CHECKLIST`, `HORIZON_BETS`): path verso una struttura a cartelle mai esistita (`1_DESIGN/PILASTRO_9.md`, `4_AI_AGENT/README.md`, `5_BROWNFIELD/README.md`, `discovery/DISCOVERY_SPIKE.md`) e doppio `../../` verso `6_STRATEGY_FRAMEWORK.md`. Il gap #1 li dichiarava risolti dal 2026-07-24. Corretti, verificati con lo stesso script: **0 link rotti**. Esempio concreto del perché la dimensione 9 è un gap reale: un self-audit può dichiararsi "fatto" senza esserlo se nessuno lo riverifica meccanicamente.

### Addendum 2026-09-04 (sessione separata, dopo `/clear`) — audit dogfooding Pilastri 1, 2, 4, 7, 8

Eseguito da una sessione nuova su richiesta dell'owner via `NEXT_SESSION.md` punto 3 (solo i 5 pilastri più rilevanti per un manuale). Baseline: `check_consistency.sh` pulito (0 link rotti, versioni coerenti, Check 3 ok).

| Pilastro | Severità | Esito |
|---|---|---|
| 1 Pre-Mortem | Alta | ✅ 5 scenari SPOF: revisione umana come unico verificatore reale; skill/CLAUDE.md non caricati senza alert; corruzione sintattica di un `*_FRAMEWORK.md` non rilevata (il check verifica solo link/versioni); context budget saturo in CRITICO tronca la lettura senza dirlo; "log farming" (voci vaghe in `SELF_IMPROVEMENT_LOG.md`, Goodhart). Nessuna azione nuova: #1 strutturale, gli altri annotati, non bloccanti |
| 2 ADR | Bloccante | ✅ N/A (audit, non decisione). Criterio di falsificazione rispettato: voce #8 del log dichiara "un solo data point, non un pattern" |
| 4 Data Provenance | Alta | ✅ Ogni claim traccia a file+sezione, ≤ 3 hop; verificato da `check_consistency.sh` |
| 7 Circuit Breakers | Bloccante | ⚠️ **Gap reale, non bloccante oggi**: `check_consistency.sh`+CI è un breaker per il drift strutturale, ma **non esiste un breaker per il loop di auto-miglioramento stesso** (dimensione 9): nessuna soglia tipo "N sessioni senza una voce reale in `SELF_IMPROVEMENT_LOG.md` → meccanismo probabilmente morto". Non costruire ora (regola anti-over-building); domanda aperta nel log (#9). Poi parzialmente affrontato con il check staleness in CI (ADR-005) |
| 8 Security | Bloccante | ✅ Nessun segreto/PII/nome progetto reale introdotto |

**Esito**: nessun pilastro Bloccante rosso; un gap reale (Pilastro 7 sul loop), coerente con la dimensione 9 e reso più specifico (manca un trigger a soglia, non solo "poche voci").

---

## Collegamenti

[0_META_FRAMEWORK.md](./0_META_FRAMEWORK.md) (governance, Area C) · [7_COLLABORATION_FRAMEWORK.md](./7_COLLABORATION_FRAMEWORK.md) Area D (Goodhart) · [FRAMEWORK_MATURITY.md](./FRAMEWORK_MATURITY.md) · [CHANGELOG.md](./CHANGELOG.md)

**Revisione**: trimestrale, agganciata a `0_META` Area C. Aggiornare le fonti se cambia il panorama (nuove versioni BMAD, nuovi tool spec-driven, nuova guidance ufficiale sugli agenti AI).
