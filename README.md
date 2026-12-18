# UML System Modelling: Library Management System

## Overview
Complete software engineering modelling repository covering UML 2.5 theory, an Online Shopping reference architecture, and full behavioral, structural, and relational specifications for a Library Management System.

## Repository Deliverables
- `report/` — 5 modular chapters compiled into `report/FULL_REPORT_DRAFT.md` (8-10 pages target)
- `diagrams/` — 15 PlantUML specifications (Use Case, Class, ERD, Sequence, Activity, State, Object, Component, Deployment)
- `db/` — Normalized 3NF DDL (`schema.sql`), views, triggers, indexes, seed data, and analytical/validation queries
- `docs/` — Engineering specifications covering requirements traceability, RBAC, API contracts, normalization, and QA test cases
- `scripts/` & `Makefile` — Automated SQLite validation, PlantUML syntax checks, and report assembly

## Quick Verification
Run `make validate && make build && make stats` to verify database integrity, check diagram sources, and compile the report draft.

## Rendered Diagrams
### Online Shopping — Use Case Diagram
![Online Shopping Use Case](diagrams/images/01-online-shopping-usecase.png)

### Online Shopping — Domain Class Diagram
![Online Shopping Class Diagram](diagrams/images/02-online-shopping-class.png)

### Library Management System — Use Case Diagram
![Library Use Case](diagrams/images/03-library-usecase.png)

### Library Management System — Class Diagram
![Library Class Diagram](diagrams/images/04-library-class.png)

### Library Management System — ERD
![Library ERD](diagrams/images/05-library-erd.png)
