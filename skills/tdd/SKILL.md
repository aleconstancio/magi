---
name: tdd
description: >-
  Use when implementing features, refactoring behavior, or fixing bugs test-first,
  or when deciding module interfaces and test boundaries.
license: MIT
---

# Test-Driven Development

Write no production behavior or bugfix without a failing test at a public seam first. Work one vertical slice at a time (`red -> green -> refactor`).

## Module & Seam Discipline

- **Public seams first:** test observable inputs, outputs, and state transitions at stable boundaries; avoid tests coupled to internal call sequences or brittle visual layout details.
- **Deep over shallow:** keep interfaces narrow over rich implementations. Apply the **deletion test**: if removing an intermediate wrapper concentrates complexity rather than scattering it, delete the wrapper. When improving a seam, migrate all callers directly and delete legacy shims instead of keeping compatibility wrappers.
- **Two real adapters earn a seam:** wait for two concrete implementations that vary across an interface before introducing an abstraction.

## Reject Test Theater

- Never mock the unit under test, swallow errors (`|| true`, silent catch), skip assertions to pass CI, or recompute expected outputs with the same logic as the implementation.
- Whenever real collaborators (SQLite, filesystem, in-memory fakes matching real invariants) stay fast, prefer them over scripted mocks.
