# magi

[![verify](https://github.com/aleconstancio/magi/actions/workflows/verify.yml/badge.svg)](https://github.com/aleconstancio/magi/actions/workflows/verify.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-orange.svg)](LICENSE)
[![Spec: agentskills.io](https://img.shields.io/badge/Spec-agentskills.io-black)](https://agentskills.io)

**Bitter-lesson cognitive skills for frontier AI agents — expansive synthesis paired with grounded engineering rigor.**

Most skill packs swing between two failure modes: bloated, babysitting checklists built for weak models, or defensive rulebooks that shrink ambition into timid half-measures and human sprint schedules. Grounded in the [*Bitter Lesson for Agent Memory*](https://hatchery.build/blog/the-bitter-lesson-for-agent-memory) and *SkillsBench* context-engineering principles, `magi` separates **expansive synthesis** (`magi`) from **execution & verification rigor** (`tdd`, `verify`, `audit`, `docs`).

```mermaid
flowchart LR
    M["magi<br/>Zoom out · Elevate · Ground"] --> T["tdd<br/>Public seams · Real collaborators"]
    T --> V["verify<br/>Live state · Tight red loop · Fresh gate"]
    V --> A["audit<br/>Cold diff · P0/P1 blockers"]
    A --> D["docs<br/>Raw cursors · Non-inferable truth"]
```

## Why MAGI

| Conventional Skill Packs | `magi` |
|---|---|
| Defensive guardrails that trim ideas prematurely | **Zoom out & elevate first**, then test against material reality |
| Invents human schedules (`2–3h`, `Week 2`, `Phase 2`) for code | **Timeless execution:** code is abundant; only human taste, capital & irreversibility carry weight |
| Multi-page instructions that dilute model attention | **CI-enforced `<= 40` lines** per `SKILL.md` (`<= 260`-char triggers) |
| Summarized handoffs and framework lock-in | **Search over pre-compression**, stack-agnostic (`agentskills.io`) |

## Install

```sh
npx skills add aleconstancio/magi
```

### Multi-Harness Setup

Point any [`agentskills.io`](https://agentskills.io)-compatible harness at `skills/`:

- **Claude Code / Codex / OpenCode / Gemini CLI / Antigravity:** install via `npx skills add aleconstancio/magi`, or symlink `skills/` into your harness skills directory (`~/.claude/skills`, `~/.codex/skills`, `~/.config/opencode/skills`, `~/.gemini/config/skills`).
- **Root Operator Charter:** pair with [`examples/global-agents.md`](examples/global-agents.md) so your global `AGENTS.md` / `CLAUDE.md` stays minimal and never duplicates or conflicts with workflow skills.

## Workflow Suite

| Skill | Role in cycle | What it enforces |
|---|---|---|
| [`magi`](skills/magi/SKILL.md) | Synthesis & framing | Zooms out across the whole field, elevates cramped prompts, pairs bold reach with material truth, executes timelessly, escalates only irreversible forks |
| [`tdd`](skills/tdd/SKILL.md) | Construction | Public seams first, deletion-tested depth, two real adapters before abstracting, zero test theater |
| [`verify`](skills/verify/SKILL.md) | Proof & debug | Live runtime inspection before editing, tight red repros, 3-strike structural cap, fresh post-edit verification (including rendered UI states) |
| [`audit`](skills/audit/SKILL.md) | Adversarial review | Cold diff audit across spec completeness, concrete failure scenarios (security, irreversibility, test theater, invented timelines), and deletable complexity |
| [`docs`](skills/docs/SKILL.md) | Memory & handoff | Minimal non-inferable repo docs (`AGENTS.md`, `ARCHITECTURE.md`, ADRs) and zero-summary volatile handoffs (raw cursors + negative ledger) |

## Design Invariants (CI-Enforced)

1. **Flat discovery:** `skills/<kebab-name>/SKILL.md` (`name == dir`, `license: MIT`).
2. **Strict attention budget:** every `SKILL.md` `<= 40` lines; `description` trigger `<= 260` characters.
3. **Zero brittle wrappers or leaks:** no local user paths (`/home/...`, `/Users/...`), no private references, and broken relative links fail CI.

## Ecosystem Pairing

- **`magi`** governs *how* agents reason, build, and verify work cleanly.
- **[`probat`](https://github.com/aleconstancio/probat)** *(Open-Source · MIT)* governs *trust and compliance* when agents act in regulated systems (anti-TOCTOU human approvals, LGPD PII crypto-shredding, offline Ed25519/JCS audit bundles, PostgreSQL `FORCE RLS`, and MCP).

## Verify Locally

```sh
bash scripts/skills-check.sh && bash scripts/skills-check.sh --self-test
# Or with Nix:
nix develop -c just verify
```

## License

MIT. See [`LICENSE`](LICENSE).
