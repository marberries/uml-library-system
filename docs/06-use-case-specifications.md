# Use Case Specifications (Library Management System)

## UC-01: Issue Book
- **Primary Actor:** Librarian
- **Secondary Actor:** Member
- **Preconditions:** Member is registered in the system; target book exists and has `is_available = TRUE`.
- **Main Flow:**
  1. Librarian enters `member_id` and `book_id`.
  2. System verifies member status and includes `Display Book Availability`.
  3. System creates a `Transaction` record with `issue_date` and calculated `due_date` (+14 days).
  4. System updates book status to `is_available = FALSE`.
- **Alternative Flow (Book Unavailable):** System displays an error message and aborts transaction creation.
- **Postconditions:** Active loan is recorded; book copy cannot be issued to another member.

## UC-02: Return Book
- **Primary Actor:** Librarian
- **Preconditions:** Active transaction exists with `return_date IS NULL`.
- **Main Flow:**
  1. Librarian scans or enters `transaction_id` (or `book_id`).
  2. System records `return_date` and updates transaction status to `RETURNED`.
  3. System restores book availability (`is_available = TRUE`).
- **Postconditions:** Book returns to available catalog inventory.

## UC-03: Generate Overdue Report
- **Primary Actor:** Librarian
- **Preconditions:** Librarian is authenticated with administrative privileges.
- **Main Flow:**
  1. Librarian selects the overdue report option.
  2. System queries all transactions where `return_date IS NULL` and `due_date < CURRENT_DATE`.
  3. System displays a structured list of overdue books and borrower contacts.
