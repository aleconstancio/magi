---
name: build
description: >-
  Use when implementing features, refactoring architecture, fixing bugs, or
  deciding module seams, types, schemas, and test boundaries.
license: MIT
---

# Build & Engineering Discipline

Build complete vertical slices with the fewest moving parts that hold every invariant. Never trade away security, data integrity, or trust boundaries for brevity.

## Elegance Ladder (Climb in Order)

Before writing new code, stop at the lowest rung that fully solves the real problem:

1. **Dissolve or delete:** remove the unnecessary constraint or dead path.
2. **Reuse:** call an existing helper, service, or sibling module in the workspace.
3. **Platform & stdlib:** use language stdlib, database constraints, or native browser/OS primitives before adding packages.
4. **Unify seams:** merge two overlapping mechanisms into one deeper interface.
5. **Minimal new code:** write the smallest clean implementation with narrow public seams.

## Architecture & Invariants

- **Blast radius first:** search all callers and contract consumers before changing shared signatures or behavior.
- **Deterministic core, thin shell:** keep domain rules and state transitions in pure, typed modules or database constraints; keep HTTP handlers, CLIs, UI layers, and AI/external adapters thin at the edge.
- **Illegal states unrepresentable:** enforce core invariants in types, schemas, and DB constraints (`CHECK`, `UNIQUE`, exclusion constraints, RLS) before scattering runtime `if` checks.
- **Fail closed & design for retries:** validate all external input, auth, tenancy, and irreversible writes; make cross-boundary writes atomic or idempotent, and surface explicit error context instead of silent fallbacks.
- **Deep over shallow:** apply the **deletion test** (if removing a wrapper concentrates complexity instead of scattering it, delete it). Migrate all callers directly, delete legacy shims and dead code in the same commit, and wait for two real varying adapters before abstracting.

## Proof & Closure

- **Falsifiable tests, zero theater:** reproduce bugfixes with a failing test at a public seam before patching; test observable behavior over internal call sequences or brittle layout details; prefer fast real collaborators (SQLite, Postgres, filesystem, in-memory fakes) over mocks of the unit under test.
- **Close through `verify`:** never swallow errors or skip assertions; finish with a fresh post-edit verification gate (`verify` when installed) before claiming completion.
