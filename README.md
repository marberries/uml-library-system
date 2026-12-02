# UML System Modelling — Library Management System

![Course](https://img.shields.io/badge/Course-Software_Engineering-blue)
![Notation](https://img.shields.io/badge/Notation-UML_2.5_%26_ERD-success)
![Task](https://img.shields.io/badge/Variant-Task_5_Library_System-orange)
![Status](https://img.shields.io/badge/Status-In_Progress-yellow)

Comprehensive system modelling project prepared for Software Engineering coursework. The repository documents theoretical foundations, reverse-engineering of a reference e-commerce model, and full UML/database design for a Library Management System.

---

## Project Scope

| Part | Topic | Key Deliverables |
| :--- | :--- | :--- |
| **Part I** | Descriptive Theory | Importance of software modelling, UML 2.5 taxonomy, Class Diagram vs. ERD comparison |
| **Part II.1** | Reference Case Study | Analysis of **Online Shopping** from uml-diagrams.org (Use Case & Domain Class Diagram) |
| **Part II.2** | Target System (Task 5) | **Library Management System** (Use Case, Class Diagram, ERD, SQL Schema & Traceability) |

---

## System Overview (Task 5: Library Management System)

### Stakeholders
* **Librarian:** Manages book catalog, registers borrowers, processes book lending/returns, and generates overdue reports.
* **Member:** Searches catalog availability and borrows or returns books.
* **System Admin:** Maintains user accounts and performs system backups.

### Core Requirements Summary
* **Catalog Management (FR1):** Add, edit, and remove book records with unique identifiers.
* **Member Registration (FR2):** Register and maintain library borrower profiles.
* **Circulation Tracking (FR3):** Record lending and return transactions with due dates.
* **Real-Time Availability (FR4):** Display current availability status for every book copy.
* **Overdue Reporting (FR5):** Identify unreturned books past their due date.

---

## Repository Structure

* **docs/00-theory-uml.md** — Modelling principles and UML 2.5 overview
* **docs/01-online-shopping.md** — Case study breakdown of the Online Shopping example
* **docs/02-library-system.md** — Library Management System functional & structural specification
* **docs/03-requirements-traceability.md** — Mapping of FR1–FR5 and NFRs to UML elements
* **diagrams/** — PlantUML diagram sources and Visual Paradigm export checklist
* **db/schema.sql** — Normalized relational DDL schema (Member, Book, Transaction)
* **db/sample_queries.sql** — Verification SQL queries for availability and overdue reports
* **report/** — Drafted English sections and submission checklist for the 8–10 page PDF report

---

## Modelling Tools
* **Visual Paradigm Online** — Creation of UML Use Case, Class, and ER diagrams
* **PlantUML** — Text-based diagram versioning and specification
* **Git & GitHub** — Incremental documentation tracking
