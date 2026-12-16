# Changelog

All notable changes to `magi` are documented here ([Keep a Changelog](https://keepachangelog.com/en/1.1.0/) / [SemVer](https://semver.org/)).

## [2.0.0] — 2026-12-16

### Added

- **`build` skill (`skills/build/SKILL.md`):** evolves `tdd` into the official 2027 agentic coding discipline — exclusive **Elegance Ladder** (*dissolve -> reuse -> stdlib/platform -> unify -> minimal code*), blast-radius caller checks, deterministic core / thin I/O shell, illegal states unrepresentable, fail-closed trust boundaries & idempotent retries, deletion-tested depth, and falsifiable public-seam tests closed via `verify`.
- **`craft` skill (`skills/craft/SKILL.md` + `references/ui-smells.md`):** domain-grounded UI taste and visual engineering discipline — anchors to `DESIGN.md`, enforces plain information architecture, *show don't tell* rendered specimens, *The Motivated Move* against 1st- and 2nd-order AI UI smells, and mandatory visual render inspection.
- **`prose` skill (`skills/prose/SKILL.md`):** dedicated human writing and editorial clarity discipline for essays, emails, one-pagers, pitches, and copy — kitchen-table clarity, connected prose over bullet crutches, proof over pitch, zero AI tells, and zero repetition.
- **`examples/design-dna.md`:** optional `<= 40`-line `DESIGN.md` template for project-level visual invariants and anti-references without hardcoding personal aesthetics into the shared skillset.
- **`SECURITY.md`:** security reporting policy and hardened GitHub Actions workflow (`permissions: contents: read` + `concurrency`).

### Changed

- **`magi`:** refactored into atomic, binary rules across `Loop`, `Output Contract`, `Hard Bans`, and `Suite Routing` — pairing maximal ambition in leverage with ruthless simplicity in form, altitude & inversion (*half the moving parts, twice the leverage*), explicit `Real Goal + External Falsifier` framing on open tasks, hands-off dialogue lock, ban on effort-based deferrals, and explicit `SKILL.md` routing across the 7-skill suite.
- **`audit`, `verify`, `docs`:** made `audit` read-only by default (report findings before editing) and extended it to rendered UI/copy regressions; strengthened `verify` browser/asset checks; added `DESIGN.md` support to `docs`.
- **`scripts/skills-check.sh`:** now enforces `license: MIT`, unique descriptions, `references/*.md <= 100` lines, and the ban on shell wrappers/executables inside `skills/`, with independent per-fixture `--self-test` assertions.
- **Public repo templates & docs:** fixed `.github/CODEOWNERS`, `.github/PULL_REQUEST_TEMPLATE.md`, `.github/ISSUE_TEMPLATE/bug_report.yml`, `.forgejo/workflows/verify.yml`, and streamlined `README.md`.

### Removed

- **`tdd` skill (`skills/tdd/SKILL.md`):** superseded by `skills/build/SKILL.md`.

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
