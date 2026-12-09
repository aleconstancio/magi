---
name: docs
description: >-
  Use when writing or pruning AGENTS.md, ARCHITECTURE.md, DESIGN.md, ADRs,
  onboarding a repository, or handing off an active session or worktree.
license: MIT
---

# Docs & Session Handoff

Search beats pre-compressed summaries. Never write prose describing code, file trees, or diffs that an agent can read directly via `git`, `rg`, or source files; persist only non-inferable truth.

## Durable Repository Surfaces

- **Host-convention first:** adapt to the repository's existing layout (`AGENTS.md`, `CLAUDE.md`, `.cursor/rules`, `docs/adr/`) instead of forcing new directories. Never leave personal agent/harness files in external repos unasked.
- **Atomic maintenance triggers (`Update-or-Delete`):** update or delete existing doc lines in the *same commit* whenever a change alters verified build/test commands, ports, env vars, domain boundaries, design tokens, or retires a module/decision. Never narrate "what was done" or stack status logs (`git log` owns history).
- **Tight budgets:** `AGENTS.md` (`<= 40` lines) for non-inferable commands and traps; `ARCHITECTURE.md` (`<= 80` lines, multi-subsystem repos only) for `concept -> path` pointers; `DESIGN.md` (`<= 40` lines, UI repos only) for domain visual invariants, voice, and explicit anti-references.
- **ADRs:** immutable decision records only when choosing between real alternatives whose *why* and rejected paths code alone cannot show.

## Volatile Session Handoff (Raw Cursors > Summary)

When pausing mid-task or switching harnesses/sessions, do **not** summarize files or code. Emit only volatile state not recoverable from `git`:

1. **Raw cursors:** repo path, branch, `git rev-parse --short HEAD`, dirty paths, and exact paths to test logs, diffs, or transcripts worth searching directly.
2. **Negative ledger:** hypotheses already tested that failed and paths explicitly rejected, with exact observed errors so the next session never repeats them.
3. **Locked boundaries & gate state:** user-confirmed constraints and the exact last verification command + real result (`pass | fail | not run` at `<sha>`).
4. **Next falsifiable probe:** one concrete command or raw file range for the receiving agent to run first.
