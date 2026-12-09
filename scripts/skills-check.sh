#!/usr/bin/env bash
# Validate agentskills.io contract, line budgets, links, wrapper bans, and portability.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MAX_SKILL_LINES="${MAX_SKILL_LINES:-40}"
MAX_REF_LINES="${MAX_REF_LINES:-100}"
MAX_DESC_CHARS="${MAX_DESC_CHARS:-260}"

check_dir() {
  local root="$1"
  local skills_dir="$root/skills"
  [ -d "$skills_dir" ] || { echo "FAIL: missing skills/"; return 1; }

  python3 - "$skills_dir" "$MAX_SKILL_LINES" "$MAX_REF_LINES" "$MAX_DESC_CHARS" <<'PY'
import os, re, stat, sys

skills_dir = sys.argv[1]
max_lines, max_ref_lines, max_desc = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
rc = 0
dirs = sorted(d for d in os.listdir(skills_dir) if os.path.isdir(os.path.join(skills_dir, d)))
if not dirs:
    print("FAIL: no skills found under skills/", file=sys.stderr)
    sys.exit(1)

leak_re = re.compile(r"(?:/home/|/Users/)[a-zA-Z0-9_-]+")
kebab_re = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")
link_re = re.compile(r"\[[^\]]+\]\((\./[^)#]+)")
script_exts = {".sh", ".bash", ".zsh", ".fish", ".ps1", ".bat", ".cmd"}
seen_descs = {}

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

    lic_m = re.search(r"(?m)^license:\s*['\"]?([^'\"\n]+)['\"]?\s*$", fm)
    if not lic_m or lic_m.group(1).strip() != "MIT":
        got = lic_m.group(1).strip() if lic_m else "<missing>"
        print(f"FAIL: {d}/SKILL.md frontmatter license '{got}' != 'MIT'")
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
    else:
        key = desc.lower()
        if key in seen_descs:
            print(f"FAIL: {d}/SKILL.md duplicates description of '{seen_descs[key]}'")
            rc = 1
        seen_descs[key] = d

    for lm in link_re.finditer(raw):
        rel = lm.group(1)
        if not os.path.exists(os.path.normpath(os.path.join(sdir, rel))):
            print(f"FAIL: {d}/SKILL.md broken relative link '{rel}'")
            rc = 1

    for root_w, _, files in os.walk(sdir):
        for fn in files:
            fpath = os.path.join(root_w, fn)
            relpath = os.path.relpath(fpath, skills_dir)
            ext = os.path.splitext(fn)[1].lower()
            mode = os.stat(fpath).st_mode
            if ext in script_exts or (mode & (stat.S_IXUSR | stat.S_IXGRP | stat.S_IXOTH)):
                print(f"FAIL: shell wrapper or executable forbidden in skills/: {relpath}")
                rc = 1
            txt = open(fpath, encoding="utf-8", errors="replace").read()
            if leak_re.search(txt):
                print(f"FAIL: hardcoded local user path in {relpath}")
                rc = 1
            if os.path.basename(root_w) == "references" and fn.endswith(".md"):
                ref_lines = txt.splitlines()
                if len(ref_lines) > max_ref_lines:
                    print(f"FAIL: {relpath} has {len(ref_lines)} lines (budget <= {max_ref_lines})")
                    rc = 1

sys.exit(rc)
PY
}

assert_reject() {
  local label="$1"
  local dir="$2"
  if check_dir "$dir" >/dev/null 2>&1; then
    echo "skills-check self-test: FAIL — red fixture '$label' passed" >&2
    exit 1
  fi
}

if [ "${1:-}" = "--self-test" ]; then
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT

  # 1. Wrong frontmatter name
  mkdir -p "$tmp/bad-name/skills/bad-name"
  printf -- '---\nname: wrong\ndescription: test\nlicense: MIT\n---\n# Bad\n' >"$tmp/bad-name/skills/bad-name/SKILL.md"
  assert_reject "bad-name" "$tmp/bad-name"

  # 2. Missing license: MIT
  mkdir -p "$tmp/no-license/skills/no-license"
  printf -- '---\nname: no-license\ndescription: test\n---\n# No license\n' >"$tmp/no-license/skills/no-license/SKILL.md"
  assert_reject "no-license" "$tmp/no-license"

  # 3. Broken relative link
  mkdir -p "$tmp/bad-link/skills/bad-link"
  printf -- '---\nname: bad-link\ndescription: test\nlicense: MIT\n---\nSee [missing](./references/nope.md)\n' >"$tmp/bad-link/skills/bad-link/SKILL.md"
  assert_reject "bad-link" "$tmp/bad-link"

  # 4. Bloated SKILL.md (> 40 lines)
  mkdir -p "$tmp/bloated/skills/bloated"
  {
    printf -- '---\nname: bloated\ndescription: test\nlicense: MIT\n---\n'
    for i in $(seq 1 40); do echo "line $i"; done
  } >"$tmp/bloated/skills/bloated/SKILL.md"
  assert_reject "bloated-skill" "$tmp/bloated"

  # 5. Bloated reference (> 100 lines)
  mkdir -p "$tmp/bloated-ref/skills/bloated-ref/references"
  printf -- '---\nname: bloated-ref\ndescription: test\nlicense: MIT\n---\nSee [ref](./references/big.md)\n' >"$tmp/bloated-ref/skills/bloated-ref/SKILL.md"
  for i in $(seq 1 105); do echo "line $i"; done >"$tmp/bloated-ref/skills/bloated-ref/references/big.md"
  assert_reject "bloated-ref" "$tmp/bloated-ref"

  # 6. Local user path leak
  mkdir -p "$tmp/leaker/skills/leaker"
  printf -- '---\nname: leaker\ndescription: test\nlicense: MIT\n---\nRead /home/alice/secret\n' >"$tmp/leaker/skills/leaker/SKILL.md"
  assert_reject "leaker" "$tmp/leaker"

  # 7. Shell wrapper inside skills/
  mkdir -p "$tmp/wrapper/skills/wrapper"
  printf -- '---\nname: wrapper\ndescription: test\nlicense: MIT\n---\n# Wrapper\n' >"$tmp/wrapper/skills/wrapper/SKILL.md"
  printf -- '#!/usr/bin/env bash\necho hi\n' >"$tmp/wrapper/skills/wrapper/run.sh"
  assert_reject "shell-wrapper" "$tmp/wrapper"

  # 8. Valid skill with reference
  mkdir -p "$tmp/valid/skills/clean/references"
  printf -- '# Note\nShort reference.\n' >"$tmp/valid/skills/clean/references/note.md"
  printf -- '---\nname: clean\ndescription: Use when testing valid skills.\nlicense: MIT\n---\n# Clean\nSee [note](./references/note.md)\n' >"$tmp/valid/skills/clean/SKILL.md"
  if ! check_dir "$tmp/valid" >/dev/null 2>&1; then
    echo "skills-check self-test: FAIL — valid fixture rejected" >&2
    exit 1
  fi

  echo "skills-check self-test: PASS (all 7 red fixtures rejected, valid fixture accepted)"
  exit 0
fi

check_dir "$ROOT" && echo "skills-check: PASS"
