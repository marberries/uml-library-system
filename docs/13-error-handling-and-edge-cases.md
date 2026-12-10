# Business Rule Exceptions & Edge Case Handling

| Scenario | Trigger Condition | System Validation Rule | Outcome |
| :--- | :--- | :--- | :--- |
| **Duplicate Book ID** | Insert into `BOOK` with existing `book_id` | Enforced by `PRIMARY KEY` constraint (NFR4) | Reject operation with duplicate identifier error |
| **Loan of Unavailable Copy** | `issueBook()` called when `BOOK.is_available = FALSE` | Precondition check in `UC-03: Issue Book` | Abort transaction; notify librarian copy is already issued |
| **Unregistered Borrower** | `issueBook()` called with unknown `member_id` | Enforced by `FOREIGN KEY (member_id)` | Reject loan; prompt borrower registration (`FR2`) |
| **Return Without Active Loan** | `returnBook()` called when `return_date` is already populated | State guard in `Transaction.returnBook()` | Reject duplicate check-in; preserve historical return date |
| **Overdue Transition** | `CURRENT_DATE > due_date` and `return_date IS NULL` | Evaluated by `V_OVERDUE_BOOKS` and `isOverdue()` | Flag transaction in overdue report (`FR5`) |
