# Domain & UML Terminology Glossary

| Term | Context | Definition |
| :--- | :--- | :--- |
| **Actor** | UML Use Case | External user role or third-party system interacting with the platform boundary |
| **Association** | UML Class / Use Case | Structural link defining communication or references between model elements |
| **Composition** | UML Class | Strong lifecycle ownership (`Account` to `ShoppingCart`) where child deletion follows parent deletion |
| **Include (`<<include>>`)** | UML Use Case | Mandatory sub-workflow always executed as part of a base use case (`Checkout` includes `Payment`) |
| **Extend (`<<extend>>`)** | UML Use Case | Optional conditional behavior augmenting a base use case (`Search Items` extends `View Items`) |
| **Multiplicity** | UML / ERD | Cardinality constraint specifying minimum and maximum allowed instance counts (`1`, `0..*`) |
| **Primary Key (PK)** | Relational ERD | Unique non-null column identifying each tuple in a database table (`book_id`, `member_id`) |
| **Foreign Key (FK)** | Relational ERD | Column referencing a primary key in another table to enforce referential integrity |
