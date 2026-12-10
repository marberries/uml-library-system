# 3. Target System Design: Library Management System

## 3.1 Functional & Non-Functional Scope
- **FR1–FR2 (Administration):** Librarian manages catalog records (`BOOK`) and registers borrowers (`MEMBER`).
- **FR3–FR4 (Circulation):** Librarian and Member check real-time availability (`BOOK.is_available`) and process book loans and returns (`LOAN_TRANSACTION`).
- **FR5 (Reporting):** System identifies unreturned copies past `due_date` via `V_OVERDUE_BOOKS`.
- **NFR1–NFR5:** Enforced through RBAC permissions, B-Tree indexes, layered components, and 3NF relational keys.

## 3.2 Structural, Behavioral & Data Models
- **Class Diagram (`04-library-class.puml`):** Defines `Book`, `Member`, and `Transaction` with explicit visibility (`-`/`+`) and `1` to `0..*` multiplicities.
- **Relational ERD (`05-library-erd.puml`):** Resolves object associations into `MEMBER`, `BOOK`, and `LOAN_TRANSACTION` normalized to Third Normal Form (3NF).
