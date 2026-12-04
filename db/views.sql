-- Database Views for Library Management System Reporting (FR4 & FR5)

CREATE VIEW IF NOT EXISTS v_available_books AS
SELECT book_id, title, author, isbn
FROM books
WHERE is_available = 1;

CREATE VIEW IF NOT EXISTS v_overdue_loans AS
SELECT
    t.transaction_id,
    m.member_id,
    m.full_name,
    m.email,
    b.book_id,
    b.title,
    t.issue_date,
    t.due_date
FROM transactions t
JOIN members m ON m.member_id = t.member_id
JOIN books b ON b.book_id = t.book_id
WHERE t.return_date IS NULL
  AND t.due_date < DATE('now');
