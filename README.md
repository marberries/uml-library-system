# UML System Modelling: Library Management System

## Overview
Complete software engineering modelling repository covering UML 2.5 theory, an Online Shopping reference architecture, and full behavioral, structural, and relational specifications for a Library Management System.

## Repository Deliverables
- `report/` — 5 modular chapters compiled into `report/FULL_REPORT_DRAFT.md` (8-10 pages target)
- `diagrams/` — 15 PlantUML specifications (Use Case, Class, ERD, Sequence, Activity, State, Object, Component, Deployment)
- `db/` — Normalized 3NF DDL (`schema.sql`), views, triggers, indexes, seed data, and analytical/validation queries
- `docs/` — 13 engineering specifications covering requirements traceability, RBAC, API contracts, normalization, and QA test cases
- `scripts/` & `Makefile` — Automated SQLite validation, PlantUML syntax checks, and report assembly

## Quick Verification
Run `make validate && make build && make stats` to verify database integrity, check diagram sources, and compile the report draft.
