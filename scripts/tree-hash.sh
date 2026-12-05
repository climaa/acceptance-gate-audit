#!/usr/bin/env bash
# tree-hash.sh <checkout> — one line per fact an audit must leave unchanged: HEAD, the
# status with ignored files, and the sha256 of every file outside .git.
set -euo pipefail
cd "$1"
git rev-parse HEAD
git status --porcelain --ignored
find . -path ./.git -prune -o -type f -print0 | LC_ALL=C sort -z | xargs -0 shasum -a 256
