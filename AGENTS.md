# MAGI

Portable frontier-agent workflow skills (`agentskills.io` compatible, MIT).

## Boundary & Invariants

1. Flat discovery under `skills/<kebab-name>/SKILL.md` (`name == dir`, `license: MIT`).
2. Strict attention budget: every `SKILL.md` `<= 40` lines; `references/*.md` `<= 100` lines; unique `description` trigger `<= 260` chars.
3. Zero shell wrappers/executables inside `skills/` and zero local user paths (`/home/...`, `/Users/...`) or private repo names.

## Verification

- Portable gate: `just skills && just skills-test` (or `bash scripts/skills-check.sh && bash scripts/skills-check.sh --self-test`)
- Full repo gate (with Nix): `nix develop -c just verify`
