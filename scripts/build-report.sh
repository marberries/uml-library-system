#!/usr/bin/env bash
set -euo pipefail

OUT="report/FULL_REPORT_DRAFT.md"
: > "$OUT"
for section in report/0[0-4]-*.md; do
  cat "$section" >> "$OUT"
  printf "

---

" >> "$OUT"
done
echo "Built unified report draft at $OUT"
