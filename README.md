# magi

[![verify](https://github.com/aleconstancio/magi/actions/workflows/verify.yml/badge.svg)](https://github.com/aleconstancio/magi/actions/workflows/verify.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-orange.svg)](LICENSE)
[![Spec: agentskills.io](https://img.shields.io/badge/Spec-agentskills.io-black)](https://agentskills.io)

**Bitter-lesson workflow skills for frontier AI agents: bidirectional elegance paired with engineering, visual craft, and human prose rigor.**

Most skill packs either bloat context with checklists built for weak models or trim ambition into timid patches and invented sprint schedules. Grounded in the [*Bitter Lesson for Agent Memory*](https://hatchery.build/blog/the-bitter-lesson-for-agent-memory) and *SkillsBench* context-engineering findings, `magi` separates **entry-point synthesis** (`magi`) from **six orthogonal execution modes** (`build`, `craft`, `prose`, `verify`, `audit`, `docs`). Every rule is atomic, falsifiable, and CI-enforced under `<= 40` lines per `SKILL.md`.

```mermaid
flowchart LR
    M["magi<br/>Raw reality · Inversion · Route"] --> B["build<br/>Elegance ladder · Invariants"]
    M --> C["craft<br/>Domain thesis · Show · Anti-slop"]
    M --> P["prose<br/>Human voice · Proof · Clarity"]
    B --> V["verify<br/>Live state · Visual proof · Gate"]
    C --> V
    P --> A["audit<br/>Cold read-only review · P0/P1"]
    V --> A
    A --> D["docs<br/>Raw cursors · Non-inferable truth"]
```

## Install

```sh
npx skills add aleconstancio/magi
```

### Multi-Harness Setup

Point any [`agentskills.io`](https://agentskills.io)-compatible harness at `skills/`:

- **Claude Code / Codex / OpenCode / Gemini CLI / Antigravity:** install with `npx skills add aleconstancio/magi`, or symlink `skills/` into `~/.claude/skills`, `~/.codex/skills`, `~/.config/opencode/skills`, or `~/.gemini/config/skills`.
- **Root Operator Charter:** pair with [`examples/global-agents.md`](examples/global-agents.md) so your global `AGENTS.md` or `CLAUDE.md` stays minimal and never duplicates workflow skills.
- **Project Taste Anchor:** drop a short `DESIGN.md` in any UI repo using [`examples/design-dna.md`](examples/design-dna.md) so `craft` adapts to your domain instead of imposing a generic aesthetic.

## Typical Flow

```text
/magi   -> inspect raw repo + sibling assets, state Real Goal + External Falsifier, lock P0/P1
/build  -> climb the Elegance Ladder, enforce invariants in types/DB, test public seams
/craft  -> anchor to DESIGN.md, show rendered specimens, inspect real desktop/mobile/theme renders
/prose  -> write plain, non-AI essays, emails, one-pagers, or product copy
/verify -> prove against live runtime, screenshots, console/network, and fresh gate
/audit  -> read-only cold review over diff and rendered surfaces (P0/P1/P2 verdict)
/docs   -> update only non-inferable repo docs or emit raw-cursor handoffs
```

## Workflow Suite

| Skill | Role | What it enforces |
|---|---|---|
| [`magi`](skills/magi/SKILL.md) | Synthesis & routing | Raw reality + sibling assets, altitude & inversion (*half the moving parts, twice the leverage*), explicit `Real Goal + External Falsifier`, hands-off dialogue lock, timeless execution, explicit `SKILL.md` routing |
| [`build`](skills/build/SKILL.md) | Coding & architecture | Ordered Elegance Ladder (*dissolve -> reuse -> stdlib/platform -> unify -> minimal code*), blast-radius caller checks, deterministic core / thin shell, illegal states unrepresentable, fail-closed retries, public-seam tests |
| [`craft`](skills/craft/SKILL.md) | UI taste & visual craft | Domain/`DESIGN.md` anchor, plain information architecture, rendered specimens (*show don't tell*), *The Motivated Move* + [anti-slop reference](skills/craft/references/ui-smells.md), mandatory visual render inspection |
| [`prose`](skills/prose/SKILL.md) | Human writing & copy | Kitchen-table clarity, connected prose over bullet crutches, proof over pitch, zero AI tells, zero repetition |
| [`verify`](skills/verify/SKILL.md) | Proof & debug | Live runtime inspection before editing, tight red repros, 3-strike structural cap, fresh post-edit verification across CLI, tests, and rendered UI states |
| [`audit`](skills/audit/SKILL.md) | Adversarial review | Read-only cold diff & rendered-UI audit across spec completeness, security, irreversibility, UI/copy regressions, test theater, effort-based deferrals, and deletable complexity |
| [`docs`](skills/docs/SKILL.md) | Memory & handoff | Minimal non-inferable repo docs (`AGENTS.md`, `ARCHITECTURE.md`, `DESIGN.md`, ADRs) and zero-summary volatile handoffs (raw cursors + negative ledger) |

## Design Invariants (CI-Enforced)

1. **Flat discovery:** `skills/<kebab-name>/SKILL.md` (`name == dir`, `license: MIT`).
2. **Strict attention budget:** every `SKILL.md` `<= 40` lines; `references/*.md` `<= 100` lines; unique `description` triggers `<= 260` characters.
3. **Zero wrappers or leaks:** no shell scripts or executables inside `skills/`, no local user paths (`/home/...`, `/Users/...`), and broken relative links fail CI.

## Ecosystem Pairing

- **`magi`** governs *how* agents reason, design, build, write, and verify work cleanly.
- **[`probat`](https://github.com/aleconstancio/probat)** *(Open-Source, MIT)* governs *trust and compliance* when agents act in regulated systems (anti-TOCTOU human approvals, LGPD PII crypto-shredding, offline Ed25519/JCS audit bundles, PostgreSQL `FORCE RLS`, and MCP).

## Verify Locally

```sh
bash scripts/skills-check.sh && bash scripts/skills-check.sh --self-test
# Or with Nix:
nix develop -c just verify
```

## License

MIT. See [`LICENSE`](LICENSE).
