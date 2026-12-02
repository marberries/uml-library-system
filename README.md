# UML System Modelling — Library Management System

![CI Validation](https://github.com/marberries/uml-library-system/actions/workflows/ci.yml/badge.svg)
![Course](https://img.shields.io/badge/Course-Software_Engineering-blue)
![Notation](https://img.shields.io/badge/Notation-UML_2.5_%26_ERD-success)
![Task](https://img.shields.io/badge/Variant-Task_5_Library_System-orange)

Comprehensive system modelling project prepared for Software Engineering coursework. The repository documents theoretical foundations, reverse-engineering of a reference e-commerce model, and full UML/database design for a Library Management System.

---

## Project Scope

| Part | Topic | Key Deliverables |
| :--- | :--- | :--- |
| **Part I** | Descriptive Theory | Importance of software modelling, UML 2.5 taxonomy, Class Diagram vs. ERD comparison |
| **Part II.1** | Reference Case Study | Analysis of **Online Shopping** from uml-diagrams.org (Use Case & Domain Class Diagram) |
| **Part II.2** | Target System (Task 5) | **Library Management System** (Use Case, Class Diagram, ERD, SQL Schema & Traceability) |

---

## Repository Structure

* **docs/00-theory-uml.md** — Modelling principles and UML 2.5 overview
* **docs/01-online-shopping.md** — Case study breakdown of the Online Shopping example
* **docs/02-library-system.md** — Library Management System functional & structural specification
* **docs/03-requirements-traceability.md** — Mapping of FR1–FR5 and NFRs to UML elements
* **docs/04-modeling-conventions.md** — Naming rules for UML and relational schemas
* **docs/05-visual-paradigm-guide.md** — Assembly guide for all 5 diagrams in Visual Paradigm
* **docs/06-use-case-specifications.md** — Detailed preconditions and flows for core use cases
* **docs/07-glossary.md** — Glossary of UML and database terminology
* **diagrams/** — PlantUML diagram sources and Visual Paradigm checklist
* **db/schema.sql** & **db/sample_queries.sql** — Normalized relational DDL and FR4/FR5 queries
* **report/** — Drafted English sections for the 8–10 page report
* **scripts/build-report.sh** — Helper script to merge all report sections into a single file
