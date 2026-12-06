set shell := ["bash", "-euo", "pipefail", "-c"]

default: verify

fmt:
    git ls-files -z '*.nix' | xargs -0 nixfmt

fmt-check:
    git ls-files -z '*.nix' | xargs -0 nixfmt --check

lint:
    statix check .

skills:
    bash scripts/skills-check.sh

skills-test:
    bash scripts/skills-check.sh --self-test

verify: fmt-check lint skills skills-test

ci: verify
