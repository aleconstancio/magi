---
name: verify
description: >-
  Use when diagnosing bugs, test failures, CI or runtime errors, and before
  claiming any fix, build, or task is complete.
license: MIT
---

# Verify & Debug

Investigate live runtime reality before editing code, reproduce failures tightly before fixing, and prove completion with fresh post-edit verification.

## Discipline

1. **Inspect live state first:** verify actual `PATH`, `readlink -f`, permissions, env vars, open ports, database state, and full error logs via direct commands before attributing cause to source code.
2. **Tight red loop before patching:** build the smallest failing reproduction at the nearest seam (unit test, CLI invocation, HTTP request, or real browser DOM check) so fixes are falsifiable immediately.
3. **Reuse & callers check:** read target blocks and search all callers of shared signatures before changing behavior; reuse existing helpers and stdlib before adding code.
4. **Three-strike structural cap:** hypothesis 1 fails -> hypothesis 2 tests a distinct structural cause -> strike 3 stops blind iteration and reports captured evidence with concrete trade-offs.
5. **Fresh gate & real-surface proof:** run the project's full verification command *after* the final edit, inspect real exit status and failing cases, redact secrets before quoting logs, and (when interfaces change) inspect actual browser screenshots across desktop/mobile, light/dark themes, favicon/assets, zero console/network errors, and real UI states (`empty`, `loading`, `error`, keyboard focus).
