---
name: build
description: >-
  Use when implementing features, refactoring architecture, fixing bugs, or
  deciding module seams, types, schemas, and test boundaries.
license: MIT
---

# Build & Seam Discipline

Build complete vertical slices with the fewest moving parts that still hold every invariant. Never trade away security, data integrity, or trust boundaries for brevity.

## Elegance Ladder (Climb in Order)

Before writing new code, stop at the lowest rung that fully solves the real problem:

1. **Dissolve or delete:** remove the unnecessary constraint or dead path.
2. **Reuse:** call an existing helper, service, or sibling module in the workspace.
3. **Platform & stdlib:** use language stdlib, database constraints, or native browser/OS primitives before adding packages.
4. **Unify seams:** merge two overlapping mechanisms into one deeper interface.
5. **Minimal new code:** write the smallest clean implementation with narrow public seams.

## Golden Engineering Rules

- **Illegal states unrepresentable:** encode core domain invariants in types, schemas, and database constraints (`CHECK`, `UNIQUE`, exclusion constraints, RLS) before scattering runtime `if` checks.
- **Fail closed at trust boundaries:** always validate external input, auth, tenancy, and irreversible writes; never cut these under YAGNI.
- **Deep over shallow:** apply the **deletion test** (if removing a wrapper concentrates complexity instead of scattering it, delete it). Migrate callers directly and delete legacy shims; wait for two real varying adapters before abstracting.
- **Falsifiable tests, zero theater:** reproduce bugfixes with a failing test at a public seam before patching, test observable behavior over internal call sequences or brittle layout details, and prefer fast real collaborators (SQLite, Postgres, filesystem, in-memory fakes) over mocks of the unit under test. Never swallow errors or skip assertions to pass CI.
