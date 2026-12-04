# In-Class Status Presentation Notes

## 1. Project Progress Summary
- Selected **Online Shopping** from uml-diagrams.org as the reference case study (Use Case & Domain Class Diagram).
- Selected **Task 5: Library Management System** for original system modelling.
- Completed requirements traceability across FR1-FR5 and all four Non-Functional Requirements.

## 2. Key Design Decisions
- **Use Case Diagram:** Separated responsibilities across Librarian, Member, and System Admin, enforcing availability checks via an include relationship on Issue Book.
- **Class Diagram & ERD:** Mapped the three core entities (Member, Book, Transaction) into normalized 1-to-Many relationships with unique primary keys to prevent duplicate book IDs.
- **Behavioral Extensions:** Added Sequence and State Machine diagrams to illustrate book circulation states.
