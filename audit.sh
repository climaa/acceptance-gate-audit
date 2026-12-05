#!/usr/bin/env bash
# audit.sh — the acceptance-gate audit, level 1, as the Action runs it.
#
#   audit.sh <repo> <out> <census-dir>
#
# <repo>        the checkout to audit (the caller's). Only read: it is left byte for byte as
#               it was, ignored files included.
# <out>         where discovery.json, measurement.json, verdict.md and report.md are written.
#               Must be outside <repo>.
# <census-dir>  a checkout of climaa/acceptance-gate at a release tag, with
#               `pnpm install --filter @gate/census...` done. Nothing of <repo> is installed.
#
# Level 1 is static: nothing of the audited repository is installed, built or run. fallow
# reads its files, pinned by census, through npx.
#
# Exit: 0 report written · 2 out of scope (not a JavaScript/TypeScript repository: a notice,
# not a failure, when the caller says so) · anything else: a census step failed.
set -euo pipefail

REPO=$(cd "$1" && pwd)
OUT=$2
CENSUS=$(cd "$3" && pwd)
mkdir -p "$OUT"
OUT=$(cd "$OUT" && pwd)

case "$OUT/" in
  "$REPO"/*) echo "audit: the output directory is inside the audited repository" >&2; exit 1 ;;
esac

cd "$CENSUS"

set +e
node apps/census/scripts/discover.mjs --root "$REPO" --out "$OUT"
status=$?
set -e
if [ "$status" -eq 2 ]; then
  echo "audit: out of scope — census measures JavaScript and TypeScript repositories with a root package.json" >&2
  exit 2
fi
[ "$status" -eq 0 ] || exit "$status"

node apps/census/scripts/measure.mjs --root "$REPO" --out "$OUT" \
  --config "$OUT/discovery.json" --level 1

# A verdict is written by a person who has read the repository; nobody has. The report says
# so instead of computing one, and names no priorities.
cat > "$OUT/verdict.md" <<'EOF'
---
top: []
limits:
  - Level 1 runs nothing of the repository: no install, no test, no build, no page is opened.
  - It does not detect runtime behaviour, security issues, accessibility, performance or business logic.
  - Files loaded by path (content, fixtures) may show as unused; generated scaffolding is counted as written code.
  - It is a measurement at one commit, not a warranty.
---

**This is an automated level 1 measurement: no person has read this repository.** It lists what
static analysis finds — functions over the complexity ceiling, unused files and dependencies,
duplicated blocks, import cycles, missing route states and a missing acceptance suite — grouped by
theme. A verdict (can this be built on, and at what cost?) and the priorities that remove the most
risk are written by a person in a reviewed audit, which can also run the tests (level 2), the
interface (level 3) and an acceptance suite (level 4).
EOF

node apps/census/scripts/report.mjs --data "$OUT" --verdict "$OUT/verdict.md" --out "$OUT/report.md"
