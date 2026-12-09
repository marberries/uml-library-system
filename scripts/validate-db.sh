#!/usr/bin/env bash
set -euo pipefail

echo "Validating schema, seed data, and reporting queries in SQLite..."
sqlite3 :memory: < <(cat db/schema.sql db/seed.sql db/queries.sql)
echo "Database validation passed successfully."
