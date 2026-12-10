#!/usr/bin/env bash
set -euo pipefail

count=0
for file in diagrams/*.puml; do
  grep -q "@startuml" "$file" && grep -q "@enduml" "$file" || { echo "Invalid PlantUML delimiters in $file"; exit 1; }
  count=$((count + 1))
done
echo "Verified $count PlantUML diagram sources successfully."
