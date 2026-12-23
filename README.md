English: [README.en.md](./README.en.md)

<div align="center">

# Operational Engineering Framework

**Manuale operativo per progettare, eseguire, operare e governare sistemi software** — greenfield e brownfield — con layer **C-level** (`6_STRATEGY`) e protocollo agenti AI.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)
[![Docs](https://img.shields.io/badge/docs-8%20frameworks-2ea44f)](./0_META_FRAMEWORK.md)
[![Executive](https://img.shields.io/badge/executive-13%20artefatti-purple)](./executive/README.md)
[![Last review](https://img.shields.io/badge/review-2026--12--23-informational)](./CHANGELOG.md)
[![Maturity target](https://img.shields.io/badge/maturity%20target-%E2%89%A5%203-orange)](./FRAMEWORK_MATURITY.md)

</div>

---

## Cos'è

Un **set di documenti operativi** — non un tool — che traduce buone pratiche di ingegneria software in checklist, gate, tier e artefatti riutilizzabili. **Non sostituisce** la documentazione del tuo prodotto: dice **come** lavorare su design, delivery, ops e legacy in modo coerente.

Principi: **dogfooding** (il manuale si governa con le proprie regole, `0_META`) · **tier-aware** (LIGHT · STANDARD · CRITICO) · **path-aware** (greenfield e brownfield convergono su Execution e Operations) · **strategy-aware** (portfolio e risk prima di Discovery) · **AI-native** (protocollo esplicito per agenti, `4_AI_AGENT`).

## Per chi è

| Ruolo | Documenti di ingresso |
|-------|----------------------|
| **CEO / CTO** | [6_STRATEGY](./6_STRATEGY_FRAMEWORK.md) · [executive/](./executive/README.md) |
| **Fellow / Principal** | [ENGINEERING_PRINCIPLES](./executive/ENGINEERING_PRINCIPLES.md) · [HORIZON_BETS](./executive/HORIZON_BETS.md) · ARB |
| **Tech lead / architect** | [1_DESIGN](./1_DESIGN_FRAMEWORK.md) · [5_BROWNFIELD](./5_BROWNFIELD_FRAMEWORK.md) · ADR |
| **Developer** | [2_EXECUTION](./2_EXECUTION_FRAMEWORK.md) · [DEFINITION_OF_DONE](./DEFINITION_OF_DONE.md) · task piccolo: [QUICK_LIGHT](./QUICK_LIGHT.md) |
| **SRE / on-call** | [3_OPERATIONS](./3_OPERATIONS_FRAMEWORK.md) · [runbooks/](./runbooks/README.md) · [DR_BACKUP_PLAN](./DR_BACKUP_PLAN.md) |
| **Product / stakeholder** | [DISCOVERY_CHECKLIST](./DISCOVERY_CHECKLIST.md) · [FRAMEWORK_MATURITY](./FRAMEWORK_MATURITY.md) |
| **Agenti AI** | [AGENTS.md](./AGENTS.md) → [4_AI_AGENT](./4_AI_AGENT_FRAMEWORK.md) · sessioni: [7_COLLABORATION](./7_COLLABORATION_FRAMEWORK.md) |

## Architettura del manuale

```mermaid
flowchart TB
    subgraph executive ["Strategy C-level"]
        STRAT["6_STRATEGY"]
        EX["executive/<br/>13 artefatti P0–P2"]
    end
    subgraph governance ["Governance"]
        META["0_META<br/>Versioning · RACI · Maturity"]
        AI["4_AI_AGENT<br/>Protocollo agenti"]
        COLLAB["7_COLLABORATION<br/>Sessione · delega · verifica"]
    end
    subgraph lifecycle ["Ciclo di vita progetto"]
        DISC["DISCOVERY_CHECKLIST"]
        DESIGN["1_DESIGN"]
        EXEC["2_EXECUTION"]
        OPS["3_OPERATIONS"]
        BF["5_BROWNFIELD"]
    end
    subgraph cross ["Artefatti trasversali"]
        DOD["DEFINITION_OF_DONE"]
        DR["DR_BACKUP_PLAN"]
        TM["THREAT_MODEL"]
        LEDGER["TECHNICAL_DEBT_LEDGER"]
        MAT["FRAMEWORK_MATURITY"]
    end
    STRAT --> EX --> DISC
    META --> AI
    COLLAB -.-> AI
    AI --> DISC
    DISC -->|greenfield| DESIGN
    DISC -->|brownfield| BF
    DESIGN --> EXEC --> OPS
    BF --> DESIGN
    BF --> EXEC
    EXEC --> DOD
    OPS --> DR
    DESIGN --> TM
    OPS --> LEDGER
    META --> MAT
    STRAT --> MAT
```

Tier del task: **LIGHT** (< 2 h, non critico, [QUICK_LIGHT](./QUICK_LIGHT.md)) · **STANDARD** (> 2 h, modulo persistente) · **CRITICO** (security, produzione, denaro — non negoziabile sotto deadline). Criteri completi in [4_AI_AGENT](./4_AI_AGENT_FRAMEWORK.md) sez. A e [DEFINITION_OF_DONE](./DEFINITION_OF_DONE.md).

## Quick start

| Situazione | Percorso |
|------------|----------|
| **Nuovo progetto** | [DISCOVERY_CHECKLIST](./DISCOVERY_CHECKLIST.md) → GO · `1_DESIGN` (pilastri 1–2 minimo) · `2_EXECUTION` · `3_OPERATIONS` al primo deploy in produzione |
| **Codebase esistente** | [DISCOVERY_CHECKLIST](./DISCOVERY_CHECKLIST.md) → `5_BROWNFIELD` ASSESSMENT → INCREMENTAL o FULL → Design/Execution/Operations |
| **Task rapido** | [QUICK_LIGHT.md](./QUICK_LIGHT.md) — una pagina, senza caricare il resto |
| **Portfolio (CEO/CTO)** | P0 in [executive/](./executive/README.md) · review trimestrale con `6_STRATEGY` · maturity org ≥ 3 prima di nuove linee prodotto |
| **Agente AI** | [AGENTS.md](./AGENTS.md); con Claude Code la [skill](./.claude/skills/operational-engineering-framework/SKILL.md) carica il manuale on-demand ([ADR-004](./ADR-004.md)) |
| **Collegare il manuale a un progetto** | [ADOPTION_GUIDE.md](./ADOPTION_GUIDE.md) (submodule, skill, hook) · [ADR-006](./ADR-006.md) |

Review trimestrale con [FRAMEWORK_MATURITY](./FRAMEWORK_MATURITY.md) — target minimo **≥ 3** su produzione con utenti reali.

## Mappa dei file

| File | Contenuto |
|------|-----------|
| [0_META](./0_META_FRAMEWORK.md) · [1_DESIGN](./1_DESIGN_FRAMEWORK.md) · [2_EXECUTION](./2_EXECUTION_FRAMEWORK.md) · [3_OPERATIONS](./3_OPERATIONS_FRAMEWORK.md) | Governance · 9 pilastri di design · delivery · ops/SLO/incidenti |
| [4_AI_AGENT](./4_AI_AGENT_FRAMEWORK.md) · [5_BROWNFIELD](./5_BROWNFIELD_FRAMEWORK.md) · [6_STRATEGY](./6_STRATEGY_FRAMEWORK.md) · [7_COLLABORATION](./7_COLLABORATION_FRAMEWORK.md) | Protocollo agenti · legacy · C-level · igiene sessione owner-AI |
| [AGENTS.md](./AGENTS.md) · [QUICK_LIGHT](./QUICK_LIGHT.md) · [FAQ](./FAQ.md) | Entry point agenti · percorso LIGHT · domande frequenti |
| [DISCOVERY_CHECKLIST](./DISCOVERY_CHECKLIST.md) · [DEFINITION_OF_DONE](./DEFINITION_OF_DONE.md) · [SPEC_TEMPLATE](./SPEC_TEMPLATE.md) · [POST_MORTEM_TEMPLATE](./POST_MORTEM_TEMPLATE.md) | Pre-design · DoD per tier · unità di lavoro · post-mortem |
| [DR_BACKUP_PLAN](./DR_BACKUP_PLAN.md) · [security/](./security/THREAT_MODEL_TEMPLATE.md) · [runbooks/](./runbooks/README.md) | RTO/RPO · STRIDE (CRITICO) · 5 scenari P1–P3 con matrice severità |
| [FRAMEWORK_MATURITY](./FRAMEWORK_MATURITY.md) · [TECHNICAL_DEBT_LEDGER](./TECHNICAL_DEBT_LEDGER.md) | Adozione 0–5 (progetto e org) · debito live |
| [HEALTH](./HEALTH.md) · [SELF_IMPROVEMENT_LOG](./SELF_IMPROVEMENT_LOG.md) · [NEXT_SESSION](./NEXT_SESSION.md) | Stato di salute del manuale (confronto esterno + self-audit) · incidenti reali · handover |
| [ADOPTION_GUIDE](./ADOPTION_GUIDE.md) · [HOOKS_ENFORCEMENT_PLAN](./HOOKS_ENFORCEMENT_PLAN.md) · [executive/](./executive/README.md) | Adozione via submodule · piano Hooks · 13 artefatti C-level |
| `scripts/check_consistency.sh` · `.github/workflows/` · `.claude/` | Verifica meccanica (link e ancore, versioni, copertura skill, denylist) · CI · skill e hooks Claude Code |

## Governance e licenza

Decisioni architetturali: [ADR-000](./ADR-000.md) (9/6/5 pilastri) · [ADR-001](./ADR-001.md) (brownfield) · [ADR-002](./ADR-002.md) (strategy) · [ADR-003](./ADR-003.md) (collaborazione) · [ADR-004](./ADR-004.md) (skill) · [ADR-005](./ADR-005.md) (Hooks) · [ADR-006](./ADR-006.md) (submodule). Storico modifiche: [CHANGELOG.md](./CHANGELOG.md). Il manuale si governa con `0_META`; prossima verifica di salute: vedi [HEALTH.md](./HEALTH.md).

Licenza **MIT** — [LICENSE](./LICENSE).

<div align="center">

*Progettato per essere applicato, misurato e migliorato — non solo letto.*

</div>
