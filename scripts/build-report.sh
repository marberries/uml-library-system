#!/usr/bin/env bash
set -e

OUT="report/FULL_REPORT_DRAFT.md"
: > "$OUT"

for file in report/00-title-and-abstract.md \
            report/01-descriptive-part.md \
            report/02-practical-part1-online-shopping.md \
            report/03-practical-part2-library-system.md \
            report/04-conclusion-and-references.md; do
  cat "$file" >> "$OUT"
  printf "\n\n---\n\n" >> "$OUT"
done

echo "Built $OUT successfully."
