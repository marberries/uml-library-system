# Requirements Traceability Matrix (Task 5)

| Requirement ID | Description | Use Case | Domain Class | Database Table / Column |
| :--- | :--- | :--- | :--- | :--- |
| **FR1** | Catalog book management (add, update, remove) | `Manage Books` | `Book` | `BOOK` (`book_id`, `title`, `author`, `isbn`) |
| **FR2** | Library borrower registration | `Manage Members` | `Member` | `MEMBER` (`member_id`, `full_name`, `email`) |
| **FR3** | Book lending and return circulation | `Issue Book`, `Return Book` | `Transaction` | `LOAN_TRANSACTION` (`issue_date`, `return_date`) |
| **FR4** | Real-time book availability display | `Display Book Availability` | `Book` | `BOOK.is_available` |
| **FR5** | Overdue book reporting | `Generate Overdue Report` | `Transaction` | `LOAN_TRANSACTION.due_date`, `status` |
| **NFR1** | Role-based security restriction | `Librarian` actor boundary | Access control layer | Authenticated DB roles |
| **NFR4** | Prevention of duplicate book IDs | `Manage Books` | `Book.bookId` | `BOOK.book_id` (`PRIMARY KEY`) |
