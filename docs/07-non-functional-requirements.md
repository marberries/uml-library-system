# Non-Functional Requirements (NFR) Specification

| NFR ID | Category | Requirement | Architectural Enforcement |
| :--- | :--- | :--- | :--- |
| **NFR1** | Security | Restrict catalog modification and loan issuance to authorized librarians | Role-Based Access Control (RBAC) in Application Layer |
| **NFR2** | Performance | Return book availability search results within 1 second | B-Tree indexes on `BOOK` and `LOAN_TRANSACTION` foreign keys |
| **NFR3** | Usability | Clear separation of catalog browsing and circulation actions | Modular Use Case boundaries (`Display Availability` vs. `Issue Book`) |
| **NFR4** | Data Integrity | Prevent duplicate book IDs, duplicate member emails, and orphan loans | `PRIMARY KEY`, `UNIQUE`, and `FOREIGN KEY` constraints in 3NF DDL |
| **NFR5** | Maintainability | Decouple business logic from database persistence | Layered Component Architecture (`Controllers -> Services -> DAL`) |
