# magi

[![verify](https://github.com/aleconstancio/magi/actions/workflows/verify.yml/badge.svg)](https://github.com/aleconstancio/magi/actions/workflows/verify.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-orange.svg)](LICENSE)
[![Spec: agentskills.io](https://img.shields.io/badge/Spec-agentskills.io-black)](https://agentskills.io)

**Bitter-lesson cognitive skills for frontier AI agents — raw-reality synthesis paired with visual craft and engineering rigor.**

Most skill packs swing between two failure modes: bloated checklists built for weak models, or defensive rulebooks that shrink ambition into timid half-measures and human sprint schedules. Grounded in the [*Bitter Lesson for Agent Memory*](https://hatchery.build/blog/the-bitter-lesson-for-agent-memory) and *SkillsBench* context-engineering principles, `magi` separates **entry-point synthesis** (`magi`) from **taste & engineering execution** (`craft`, `tdd`, `verify`, `audit`, `docs`).

```mermaid
flowchart LR
    M["magi<br/>Raw reality · Deeper · Route"] --> C["craft<br/>Domain thesis · Show · Anti-slop"]
    M --> T["tdd<br/>Public seams · Real collaborators"]
    C --> V["verify<br/>Live state · Visual proof · Fresh gate"]
    T --> V
    V --> A["audit<br/>Cold diff & UI · P0/P1 blockers"]
    A --> D["docs<br/>Raw cursors · Non-inferable truth"]
```

## Why MAGI

| Conventional Skill Packs | `magi` |
|---|---|
| Abstract cheerleading or premature scope trimming | **Raw reality first, deeper not bigger**, with an external falsifier |
| Generic AI UI slop or hardcoded personal aesthetics | **Domain-anchored `craft`**, *show don't tell*, anti-slop (1st & 2nd order), optional per-repo `DESIGN.md` |
| Invents human schedules (`2–3h`, `Week 2`, `Phase 2`) for code | **Timeless execution:** only human taste, capital & irreversibility carry weight |
| Multi-page instructions that dilute model attention | **CI-enforced `<= 40` lines** per `SKILL.md` (`<= 260`-char triggers, `<= 100`-line references) |
| Summarized handoffs and framework lock-in | **Search over pre-compression**, stack-agnostic (`agentskills.io`) |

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
| [`magi`](skills/magi/SKILL.md) | Synthesis & routing | Starts at raw primary reality, deepens rough prompts without invented jargon, names an external falsifier, shows before telling, routes the suite, escalates only real forks |
| [`craft`](skills/craft/SKILL.md) | UI taste & product craft | Anchors visual thesis in domain/`DESIGN.md`, plain information architecture, rendered specimens (*show don't tell*), *The Motivated Move* + [anti-slop reference](skills/craft/references/ui-smells.md), cold screenshot critique |
| [`tdd`](skills/tdd/SKILL.md) | Construction | Public seams first, failing repro before bugfixes, deletion-tested depth, two real adapters before abstracting, zero test theater |
| [`verify`](skills/verify/SKILL.md) | Proof & debug | Live runtime inspection before editing, tight red repros, 3-strike structural cap, fresh post-edit verification (including rendered browser screenshots, themes, assets, and zero console/network errors) |
| [`audit`](skills/audit/SKILL.md) | Adversarial review | Cold diff & rendered-UI audit across spec completeness, concrete failure scenarios (security, irreversibility, UI/copy regressions, test theater, invented timelines), and deletable complexity |
| [`docs`](skills/docs/SKILL.md) | Memory & handoff | Minimal non-inferable repo docs (`AGENTS.md`, `ARCHITECTURE.md`, `DESIGN.md`, ADRs) and zero-summary volatile handoffs (raw cursors + negative ledger) |

## Design Invariants (CI-Enforced)

1. **Flat discovery:** `skills/<kebab-name>/SKILL.md` (`name == dir`, `license: MIT`).
2. **Strict attention budget:** every `SKILL.md` `<= 40` lines; `references/*.md` `<= 100` lines; unique `description` triggers `<= 260` characters.
3. **Zero wrappers or leaks:** no shell scripts/executables inside `skills/`, no local user paths (`/home/...`, `/Users/...`), and broken relative links fail CI.

## Ecosystem Pairing

- **`magi`** governs *how* agents reason, design, build, and verify work cleanly.
- **[`probat`](https://github.com/aleconstancio/probat)** *(Open-Source · MIT)* governs *trust and compliance* when agents act in regulated systems (anti-TOCTOU human approvals, LGPD PII crypto-shredding, offline Ed25519/JCS audit bundles, PostgreSQL `FORCE RLS`, and MCP).

## Verify Locally

```sh
bash scripts/skills-check.sh && bash scripts/skills-check.sh --self-test
# Or with Nix:
nix develop -c just verify
```

## License

MIT. See [`LICENSE`](LICENSE).
