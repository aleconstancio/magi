#!/usr/bin/env bash
# Validate agentskills.io contract, token/line budget, relative links, and portability.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MAX_SKILL_LINES="${MAX_SKILL_LINES:-40}"
MAX_DESC_CHARS="${MAX_DESC_CHARS:-260}"

check_dir() {
  local root="$1"
  local skills_dir="$root/skills"
  [ -d "$skills_dir" ] || { echo "FAIL: missing skills/"; return 1; }

  python3 - "$skills_dir" "$MAX_SKILL_LINES" "$MAX_DESC_CHARS" <<'PY'
import os, re, sys

skills_dir, max_lines, max_desc = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
rc = 0
dirs = sorted(d for d in os.listdir(skills_dir) if os.path.isdir(os.path.join(skills_dir, d)))
if not dirs:
    print("FAIL: no skills found under skills/", file=sys.stderr)
    sys.exit(1)

leak_re = re.compile(r"(?:/home/|/Users/)[a-zA-Z0-9_-]+")
kebab_re = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")
link_re = re.compile(r"\[[^\]]+\]\((\./[^)#]+)")

for d in dirs:
    sdir = os.path.join(skills_dir, d)
    path = os.path.join(sdir, "SKILL.md")
    if not os.path.isfile(path):
        print(f"FAIL: missing {path}")
        rc = 1
        continue
    if not kebab_re.match(d):
        print(f"FAIL: directory '{d}' is not kebab-case")
        rc = 1

    raw = open(path, encoding="utf-8").read()
    lines = raw.splitlines()
    if len(lines) > max_lines:
        print(f"FAIL: {d}/SKILL.md has {len(lines)} lines (budget <= {max_lines})")
        rc = 1

    m = re.match(r"^---\n(.*?)\n---\n", raw, flags=re.S)
    if not m:
        print(f"FAIL: {d}/SKILL.md missing YAML frontmatter")
        rc = 1
        continue
    fm = m.group(1)

    name_m = re.search(r"(?m)^name:\s*['\"]?([^'\"\n]+)['\"]?\s*$", fm)
    if not name_m or name_m.group(1).strip() != d:
        got = name_m.group(1).strip() if name_m else "<missing>"
        print(f"FAIL: {d}/SKILL.md frontmatter name '{got}' != '{d}'")
        rc = 1

    desc_m = re.search(r"(?ms)^description:\s*(?:>-\s*\n((?:\s+.*\n?)+)|['\"]?([^\n]+?)['\"]?\s*$)", fm)
    desc = ""
    if desc_m:
        desc = " ".join((desc_m.group(1) or desc_m.group(2) or "").split())
    if not desc:
        print(f"FAIL: {d}/SKILL.md missing frontmatter description")
        rc = 1
    elif len(desc) > max_desc:
        print(f"FAIL: {d}/SKILL.md description is {len(desc)} chars (budget <= {max_desc})")
        rc = 1

    for lm in link_re.finditer(raw):
        rel = lm.group(1)
        if not os.path.exists(os.path.normpath(os.path.join(sdir, rel))):
            print(f"FAIL: {d}/SKILL.md broken relative link '{rel}'")
            rc = 1

    for root_w, _, files in os.walk(sdir):
        for fn in files:
            fpath = os.path.join(root_w, fn)
            txt = open(fpath, encoding="utf-8", errors="replace").read()
            if leak_re.search(txt):
                print(f"FAIL: hardcoded local user path in {os.path.relpath(fpath, skills_dir)}")
                rc = 1

sys.exit(rc)
PY
}

if [ "${1:-}" = "--self-test" ]; then
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT

  mkdir -p "$tmp/skills/bad-name" "$tmp/skills/bloated" "$tmp/skills/leaker"
  printf -- '---\nname: wrong\ndescription: test\n---\n# Bad\nSee [missing](./references/nope.md)\n' >"$tmp/skills/bad-name/SKILL.md"
  {
    printf -- '---\nname: bloated\ndescription: test\n---\n'
    for i in $(seq 1 40); do echo "line $i"; done
  } >"$tmp/skills/bloated/SKILL.md"
  printf -- '---\nname: leaker\ndescription: test\n---\nRead /home/alice/secret\n' >"$tmp/skills/leaker/SKILL.md"

  if check_dir "$tmp" >/dev/null 2>&1; then
    echo "skills-check self-test: FAIL — red fixtures passed" >&2
    exit 1
  fi

  rm -rf "$tmp/skills/bad-name" "$tmp/skills/bloated" "$tmp/skills/leaker"
  mkdir -p "$tmp/skills/clean/references"
  touch "$tmp/skills/clean/references/note.md"
  printf -- '---\nname: clean\ndescription: Use when testing valid skills.\n---\n# Clean\nSee [note](./references/note.md)\n' >"$tmp/skills/clean/SKILL.md"

  if ! check_dir "$tmp" >/dev/null 2>&1; then
    echo "skills-check self-test: FAIL — valid fixture rejected" >&2
    exit 1
  fi

  echo "skills-check self-test: PASS (all red fixtures rejected)"
  exit 0
fi

check_dir "$ROOT" && echo "skills-check: PASS"
