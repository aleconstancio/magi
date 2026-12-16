---
name: audit
description: >-
  Use when reviewing a branch, PR, diff, rendered UI, architecture, or spec
  adversarially to verify whether behavior, invariants, taste, and proof hold.
license: MIT
---

# Cold Audit

Perform adversarial review over the actual diff (`git diff <merge-base>...HEAD`), target contract, and fresh verification output, ideally in an isolated context blind to author intent. For spec or architecture reviews without a diff, audit against live system constraints and primary evidence.

**Read-only by default:** report findings and verdict first; never edit files during an audit unless the user explicitly asks to apply fixes.

## Independent Axes

1. **Spec completeness & creep:** check every requirement in the agreed goal/contract and flag both unimplemented behavior and unrequested changes.
2. **Concrete failure standards:** read callers of changed seams and report only real risks backed by an explicit failing input, screenshot, or scenario (never vague suggestions):
   - Auth, tenancy isolation, and secret/credential exposure.
   - Irreversible host, schema, or data-loss operations.
   - Test theater (mocks of target behavior, skipped failures, tautological assertions) and stale verification runs.
   - Rendered UI & copy regressions when interfaces change: unmotivated flourishes, context leakage, invented jargon or corporate acronyms, broken contrast/clipping, missing dark/light or mobile fit, and broken assets/favicons.
   - Unbounded deferrals, partial implementations, invented agent timelines/time estimates, or effort-based shortcuts (`Phase 2`, `for now`, temporary shims) when the complete fix fits the run without an external blocker; allow `shortcut: <ceiling>, <trigger>` only for genuine external blocks.
   - Deletable shallow abstractions or duplicated logic (`lean: -N lines`).

## Verdict Rule

Separate critical blockers (`P0`, breaks invariants/data/security) from structural risks (`P1`) and optional cleanups (`P2`). Refuse completion if any `P0` holds or if verification did not run cleanly after the last edit.
