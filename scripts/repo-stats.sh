#!/usr/bin/env bash
set -euo pipefail

echo "=== Repository Deliverables Summary ==="
echo "PlantUML Diagrams (.puml): $(find diagrams -name "*.puml" | wc -l | tr -d " ")"
echo "SQL Schema & Query Files (.sql): $(find db -name "*.sql" | wc -l | tr -d " ")"
echo "Specification Docs (.md): $(find docs -name "*.md" | wc -l | tr -d " ")"
echo "Report Modules (.md): $(find report -name "*.md" | wc -l | tr -d " ")"
