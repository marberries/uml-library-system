# Build & Validation Scripts

## Available Automation
- `scripts/build-report.sh` — Concatenates modular Markdown chapters (`00` through `04`) into the unified `report/FULL_REPORT_DRAFT.md` deliverable.

## Verification Workflow
1. Edit individual section files inside `report/` to keep diffs clean and modular.
2. Run `./scripts/build-report.sh` to regenerate the full draft.
3. Validate SQL DDL syntax against SQLite or Oracle XE before updating `db/schema.sql`.
4. Verify all diagram references in `diagrams/README.md` match exported files in `diagrams/images/`.
