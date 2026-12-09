# Acceptance Test Cases (FR1 - FR5 & NFR4)

| Test ID | Requirement | Input Data | Expected Result |
| :--- | :--- | :--- | :--- |
| **TC-01** | FR1 (Add Book) | `book_id=B010`, valid title, author, ISBN | Record inserted into `BOOK` with `is_available=TRUE` |
| **TC-02** | NFR4 (Unique ID) | Duplicate `book_id=B010` | Database rejects insert with `PRIMARY KEY` constraint error |
| **TC-03** | FR2 (Register Member) | `member_id=M010`, unique email | Record inserted into `MEMBER` with registration date |
| **TC-04** | FR3 (Issue Book) | Valid `member_id` and available `book_id` | New row in `LOAN_TRANSACTION` (`ISSUED`), `BOOK.is_available=FALSE` |
| **TC-05** | FR5 (Overdue Report) | `return_date IS NULL` and `due_date < CURRENT_DATE` | Transaction returned in overdue query output |
