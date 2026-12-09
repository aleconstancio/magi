# Contributing to magi

1. Add or edit a skill under `skills/<kebab-name>/SKILL.md` (`name == dir`, `license: MIT`).
2. Keep every `SKILL.md` `<= 40` lines, any on-demand `references/*.md` `<= 100` lines, and `description` `<= 260` characters.
3. Run the verification gate before claiming completion:
   ```sh
   bash scripts/skills-check.sh && bash scripts/skills-check.sh --self-test
   # Or with Nix:
   nix develop -c just verify
   ```
4. Use Conventional Commits (`type(scope): description`).

## Rules

- **Workflow discipline over stack syntax.** Keep skills stack-agnostic and free of host config, local user paths (`/home/...`, `/Users/...`), or framework rules that belong in project `AGENTS.md` / `DESIGN.md` files.
- **No disposable wrappers.** Do not add shell scripts or executables inside `skills/`.
- **Prose is the product.** Encode falsifiable behavior and invariants; avoid duplicated rules or roleplay.
