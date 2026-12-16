# magi

[![verify](https://github.com/aleconstancio/magi/actions/workflows/verify.yml/badge.svg)](https://github.com/aleconstancio/magi/actions/workflows/verify.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-orange.svg)](LICENSE)
[![Spec: agentskills.io](https://img.shields.io/badge/Spec-agentskills.io-black)](https://agentskills.io)

**Bitter-lesson cognitive skills for frontier AI agents — bidirectional elegance paired with engineering, visual craft, and human prose rigor.**

Most skill packs swing between two failure modes: bloated checklists built for weak models, or defensive rulebooks that shrink ambition into timid half-measures and human sprint schedules. Grounded in the [*Bitter Lesson for Agent Memory*](https://hatchery.build/blog/the-bitter-lesson-for-agent-memory) and *SkillsBench* context-engineering principles, `magi` separates **entry-point synthesis** (`magi`) from **six orthogonal execution modes** (`build`, `craft`, `prose`, `verify`, `audit`, `docs`).

```mermaid
flowchart LR
    M["magi<br/>Raw reality · Inversion · Elegance"] --> B["build<br/>Elegance ladder · Invariants · Seams"]
    M --> C["craft<br/>Domain thesis · Show · Anti-slop"]
    M --> P["prose<br/>Human voice · Proof · Clarity"]
    B --> V["verify<br/>Live state · Visual proof · Fresh gate"]
    C --> V
    P --> A["audit<br/>Cold read-only review · P0/P1"]
    V --> A
    A --> D["docs<br/>Raw cursors · Non-inferable truth"]
```

## Why MAGI

| Conventional Skill Packs | `magi` |
|---|---|
| Abstract cheerleading or premature scope trimming | **Altitude & inversion first**, paired with an **Elegance Ladder** (more leverage, fewer moving parts) |
| Generic AI UI slop or hardcoded personal aesthetics | **Domain-anchored `craft`**, *show don't tell*, anti-slop (1st & 2nd order), optional per-repo `DESIGN.md` |
| Robotic AI writing (bullet crutches, em-dash tics, corporate jargon) | Dedicated **`prose`** skill for natural, plain-spoken human writing |
| Invents human schedules (`2–3h`, `Week 2`, `Phase 2`) for code | **Timeless execution:** code volume is never a cost; only human taste, capital & irreversibility carry weight |
| Multi-page instructions that dilute model attention | **CI-enforced `<= 40` lines** per `SKILL.md` (`<= 260`-char triggers, `<= 100`-line references) |

## Install

```sh
npx skills add aleconstancio/magi
```

### Multi-Harness Setup

Point any [`agentskills.io`](https://agentskills.io)-compatible harness at `skills/`:

- **Claude Code / Codex / OpenCode / Gemini CLI / Antigravity:** install via `npx skills add aleconstancio/magi`, or symlink `skills/` into your harness skills directory (`~/.claude/skills`, `~/.codex/skills`, `~/.config/opencode/skills`, `~/.gemini/config/skills`).
- **Root Operator Charter:** pair with [`examples/global-agents.md`](examples/global-agents.md) so your global `AGENTS.md` / `CLAUDE.md` stays minimal and never duplicates workflow skills.
- **Project Taste Anchor:** drop a short `DESIGN.md` in any UI repo using [`examples/design-dna.md`](examples/design-dna.md) so `craft` adapts to your domain without polluting the shared skillset.

## Workflow Suite

| Skill | Role in cycle | What it enforces |
|---|---|---|
| [`magi`](skills/magi/SKILL.md) | Synthesis & routing | Raw reality + sibling assets, altitude & inversion (*half parts, twice leverage*), Elegance Ladder, explicit `Real Goal + External Falsifier`, hands-off dialogue lock, suite routing |
| [`build`](skills/build/SKILL.md) | Engineering construction | Elegance Ladder (dissolve -> reuse -> stdlib/platform -> unify -> minimal code), illegal states unrepresentable, fail closed at trust boundaries, public-seam tests, zero test theater |
| [`craft`](skills/craft/SKILL.md) | UI taste & product craft | Domain/`DESIGN.md` anchor, plain information architecture, rendered specimens (*show don't tell*), *The Motivated Move* + [anti-slop reference](skills/craft/references/ui-smells.md), mandatory visual render inspection |
| [`prose`](skills/prose/SKILL.md) | Human writing & copy | Kitchen-table clarity, connected prose over bullet crutches, proof over pitch, zero AI tells (em-dashes, filler transitions), zero repetition |
| [`verify`](skills/verify/SKILL.md) | Proof & debug | Live runtime inspection before editing, tight red repros, 3-strike structural cap, fresh post-edit verification (including rendered browser screenshots, themes, assets, and zero console/network errors) |
| [`audit`](skills/audit/SKILL.md) | Adversarial review | Read-only cold diff & rendered-UI audit across spec completeness, concrete failure scenarios (security, irreversibility, UI/copy regressions, test theater, effort-based deferrals), and deletable complexity |
| [`docs`](skills/docs/SKILL.md) | Memory & handoff | Minimal non-inferable repo docs (`AGENTS.md`, `ARCHITECTURE.md`, `DESIGN.md`, ADRs) and zero-summary volatile handoffs (raw cursors + negative ledger) |

## Design Invariants (CI-Enforced)

1. **Flat discovery:** `skills/<kebab-name>/SKILL.md` (`name == dir`, `license: MIT`).
2. **Strict attention budget:** every `SKILL.md` `<= 40` lines; `references/*.md` `<= 100` lines; unique `description` triggers `<= 260` characters.
3. **Zero wrappers or leaks:** no shell scripts/executables inside `skills/`, no local user paths (`/home/...`, `/Users/...`), and broken relative links fail CI.

## Ecosystem Pairing

- **`magi`** governs *how* agents reason, design, build, write, and verify work cleanly.
- **[`probat`](https://github.com/aleconstancio/probat)** *(Open-Source · MIT)* governs *trust and compliance* when agents act in regulated systems (anti-TOCTOU human approvals, LGPD PII crypto-shredding, offline Ed25519/JCS audit bundles, PostgreSQL `FORCE RLS`, and MCP).

## Verify Locally

```sh
bash scripts/skills-check.sh && bash scripts/skills-check.sh --self-test
# Or with Nix:
nix develop -c just verify
```

## License

MIT. See [`LICENSE`](LICENSE).
