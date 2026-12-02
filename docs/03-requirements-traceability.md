# Requirements Traceability Matrix (Task 5)

## Functional Requirements Coverage
- **FR1 (Add/Edit/Remove Books):** Use Case `Manage Books` -> `Book` class methods -> `books` table.
- **FR2 (Register Borrowers):** Use Case `Manage Members` -> `Member.registerMember()` -> `members` table.
- **FR3 (Lending & Return Transactions):** Use Cases `Issue Book` / `Return Book` -> `Transaction` class -> `transactions` table.
- **FR4 (Book Availability Status):** Use Case `Check Book Availability` -> `Book.isAvailable` attribute -> `books.is_available`.
- **FR5 (Overdue Books Report):** Use Case `Generate Overdue Report` -> `Transaction.generateOverdueReport()` -> query on `due_date < CURRENT_DATE AND return_date IS NULL`.

## Non-Functional Requirements Coverage
- **Security:** Role separation in Use Case Diagram (`Librarian` vs `Member` vs `System Admin`).
- **Reliability:** Referential integrity via Foreign Keys (`member_id`, `book_id`) in `transactions`.
- **Usability:** Simplified search and single-step checkout flow in Use Case model.
- **Data Integrity:** `PRIMARY KEY` constraint on `book_id` prevents duplicate book identifiers.
