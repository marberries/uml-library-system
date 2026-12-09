# Detailed Use Case Specifications

## UC-03: Issue Book
- **Primary Actor:** Librarian
- **Secondary Actor:** Member
- **Preconditions:** Member is registered in `MEMBER`; target copy exists in `BOOK` with `is_available = TRUE`.
- **Main Success Scenario:**
  1. Librarian enters `member_id` and `book_id`.
  2. System verifies member eligibility and checks `Book.checkAvailability()`.
  3. System creates a `LOAN_TRANSACTION` record with `status = ISSUED` and `due_date = issue_date + 14 days`.
  4. System updates `BOOK.is_available` to `FALSE`.
- **Postconditions:** Active loan is recorded and book status reflects unavailability.

## UC-04: Return Book
- **Primary Actor:** Librarian
- **Preconditions:** Active transaction exists in `LOAN_TRANSACTION` with `return_date IS NULL`.
- **Main Success Scenario:**
  1. Librarian scans `book_id` upon return.
  2. System sets `return_date = CURRENT_DATE` and updates `status` to `RETURNED`.
  3. System sets `BOOK.is_available` back to `TRUE`.
