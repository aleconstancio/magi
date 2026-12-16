# Changelog

All notable changes to `magi` are documented here ([Keep a Changelog](https://keepachangelog.com/en/1.1.0/) / [SemVer](https://semver.org/)).

## [Unreleased]

### Added

- **`craft` skill (`skills/craft/SKILL.md` + `references/ui-smells.md`):** domain-grounded UI taste and visual engineering discipline — anchors to `DESIGN.md`, enforces plain information architecture, *show don't tell* rendered specimens, *The Motivated Move* against 1st- and 2nd-order AI UI smells, and cold visual screenshot critique.
- **`examples/design-dna.md`:** optional `<= 40`-line `DESIGN.md` template for project-level visual invariants and anti-references without hardcoding personal aesthetics into the shared skillset.

### Changed

- **`magi`:** refactored into atomic, binary rules across `Loop`, `Output Contract`, `Hard Bans`, and `Suite Routing` — pairing maximal ambition in leverage with ruthless simplicity in form, explicit `Real Goal + External Falsifier` framing on open tasks, altitude-first reasoning, hands-off dialogue lock, ban on effort-based deferrals, and explicit `SKILL.md` routing.
- **`audit`, `craft`, `verify`, `docs`, `tdd`:** made `audit` read-only by default (report findings before editing) and extended it to rendered UI/copy regressions; made `ui-smells.md` reading, visual render inspection, and banning corporate acronyms mandatory in `craft`; strengthened `verify` browser checks; added `DESIGN.md` support to `docs`; clarified bugfix red-repro discipline in `tdd`.
- **`scripts/skills-check.sh`:** now enforces `license: MIT`, unique descriptions, `references/*.md <= 100` lines, and the ban on shell wrappers/executables inside `skills/`, with independent per-fixture `--self-test` assertions.

## [1.0.0] — 2026-12-06

### Added

- Initial public release of `magi` as a portable five-skill workflow suite (`magi`, `tdd`, `verify`, `audit`, `docs`) compatible with `agentskills.io`.
- **`magi`:** expansive synthesis and grounded execution entry point — zooms out across the full field, elevates rough inputs, operates timelessly without invented schedules or size-based phasing, and escalates only real irreversible forks.
- **`tdd`:** public-seam-first test discipline with deletion-tested abstractions and strict rejection of test theater.
- **`verify`:** live runtime inspection, tight red-loop reproduction, three-strike structural cap, and fresh post-edit verification across rendered UI states.
- **`audit`:** cold adversarial diff review catching spec drift, security/data-loss hazards, test theater, invented agent timelines, and deletable complexity.
- **`docs`:** minimal non-inferable repository docs (`AGENTS.md`, `ARCHITECTURE.md`, ADRs) and raw-cursor volatile session handoffs.
- CI-enforced portability and attention-budget gate (`scripts/skills-check.sh` + `--self-test`, GitHub Actions, and Nix flake).
- Minimal root charter pairing example in `examples/global-agents.md`.
