# Operational Engineering Framework (English summary)

> The full manual is written in **Italian**. This page is a short English entry point for people who want to evaluate or adopt it. The manual is not translated.

## What it is

A set of Markdown documents (not a tool) that turns software engineering good practice into checklists, gates, tiers and reusable artifacts. It covers design, delivery, operations and legacy work, plus a C-level strategy layer and an explicit protocol for AI coding agents. It does not replace your product documentation: it says *how* to work on it.

Core ideas:

- **Tiers**: LIGHT (under 2 h, reversible, non-critical), STANDARD, CRITICAL (security, production, money). The tier decides which checklists apply.
- **Greenfield vs brownfield**: new systems go through `1_DESIGN` (nine design pillars); existing ones start with a `5_BROWNFIELD` assessment.
- **Mechanical checks**: a script and CI verify broken links and anchors, version consistency and skill coverage, so the manual does not rely on self-declared "done".
- **Anti-over-building**: add only what solves an observed problem, in the simplest way.

## Who it is for

Tech leads and architects (design, ADRs), developers (execution, definition of done), SRE (operations, runbooks), CTO/CEO (strategy and the `executive/` artifacts), and AI agents (`AGENTS.md`).

## Files

| File | Content |
|---|---|
| `0_META_FRAMEWORK.md` | Governance of the manual itself |
| `1_DESIGN_FRAMEWORK.md` | Nine design pillars |
| `2_EXECUTION_FRAMEWORK.md` | Delivery |
| `3_OPERATIONS_FRAMEWORK.md` | Operations, SLOs, incidents |
| `4_AI_AGENT_FRAMEWORK.md` | Protocol for AI agents |
| `5_BROWNFIELD_FRAMEWORK.md` | Legacy and existing codebases |
| `6_STRATEGY_FRAMEWORK.md` | Company-level strategy |
| `7_COLLABORATION_FRAMEWORK.md` | Session hygiene, delegation, verification |
| `AGENTS.md`, `CLAUDE.md`, `QUICK_LIGHT.md` | Agent entry points; one-page path for LIGHT tasks |
| `DEFINITION_OF_DONE.md`, `DISCOVERY_CHECKLIST.md`, `SPEC_TEMPLATE.md` | Checklists and templates |
| `executive/`, `security/`, `runbooks/` | C-level artifacts, threat model template, incident runbooks |
| `ADR-000.md` to `ADR-006.md` | Architecture decisions about the manual |
| `scripts/`, `.claude/`, `.github/workflows/` | Consistency check, hook tests, Claude Code skill and hooks, CI |

## Quick start

Full steps (in Italian): `ADOPTION_GUIDE.md`. In short, for a Claude Code project:

1. Add the manual as a git submodule, pinned to an explicit commit or tag (not a moving branch):

   ```
   git submodule add https://github.com/andreafinazziinfo/operational-engineering-framework docs/framework
   git -C docs/framework checkout <tag-or-commit-sha>
   git add docs/framework .gitmodules
   ```

2. Recreate the skill at the root of your project, because Claude Code does not scan `.claude/` inside a submodule: create `.claude/skills/operational-engineering-framework/SKILL.md`, based on the one in this repo, with references pointing into `docs/framework/`.
3. Wire the hooks in your project's `.claude/settings.json`, with each `command` pointing at the scripts inside the submodule, for example `bash "$CLAUDE_PROJECT_DIR"/docs/framework/.claude/hooks/check-destructive-git.sh`.
4. Verify: run `bash docs/framework/scripts/check_consistency.sh`, then test the hooks in a live session (for example, dirty a tracked file and try `git restore <file>`: a confirmation prompt must appear).

Optional: skip the C-level layer in a purely technical project with `git -C docs/framework sparse-checkout set --no-cone '/*' '!/executive/'`.

Without Claude Code, read `AGENTS.md` and `QUICK_LIGHT.md` first; the checklists work as plain documents.

## License

MIT, see `LICENSE`.
