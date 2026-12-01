# UML System Modelling: Library Management System

## 1. Overview & Research Objective
Project repository for Software Engineering coursework (Task 5: Library Management System). The goal is to model functional and structural requirements using UML 2.5.

## 2. Domain Analysis
Digitizing library operations eliminates manual catalog errors, automates overdue fine calculations, and streamlines book reservations.

## 3. Stakeholders & Actors
- **Member:** Searches catalog, borrows/returns books, places holds.
- **Librarian:** Manages inventory, registers members, issues books.
- **System Admin:** Configures roles, backups, and system rules.

## 4. Functional Requirements
1. Search catalog by ISBN, title, author, or category.
2. Track book checkouts, renewals, and return deadlines.
3. Manage reservation queues for unavailable items.

## 5. Non-Functional Requirements
- **Reliability:** ACID transactions for loan and inventory updates.
- **Security:** Role-Based Access Control (RBAC).
- **Performance:** Catalog query response time under 500ms.

## 6. UML Diagrams

### 6.1 Use Case Diagram
Models interactions between Member, Librarian, and Admin with <<include>> and <<extend>> relationships.

### 6.2 Class Diagram
Defines static domain entities, inheritance hierarchies, and composition between Book metadata and physical BookItem copies.

### 6.3 Entity-Relationship Diagram (ERD)
Maps domain classes to normalized relational tables with primary and foreign key constraints.

### 6.4 Sequence Diagram
Illustrates message lifelines across UI, LoanController, MemberService, and BookRepository during book checkout.

### 6.5 State Machine Diagram
Tracks BookItem states: Available -> Reserved -> Loaned -> Overdue -> Available.

## 7. Repository Structure
- docs/diagrams/ - Exported UML diagrams
- docs/use-case-notes.md - Use case specs
- docs/class-model.md - Class multiplicities
- docs/erd-schema.md - Database schema notes
- README.md - Full documentation

## 8. Conclusion
The UML specification provides a verified blueprint for implementing the Library Management System.
