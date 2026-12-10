-- Reporting Views for Library Management System

CREATE VIEW IF NOT EXISTS V_AVAILABLE_CATALOG AS
SELECT book_id, title, author, isbn
FROM BOOK
WHERE is_available = TRUE;

CREATE VIEW IF NOT EXISTS V_ACTIVE_LOANS AS
SELECT t.transaction_id, m.full_name, m.email, b.title, t.issue_date, t.due_date, t.status
FROM LOAN_TRANSACTION t
JOIN MEMBER m ON t.member_id = m.member_id
JOIN BOOK b ON t.book_id = b.book_id
WHERE t.return_date IS NULL;

CREATE VIEW IF NOT EXISTS V_OVERDUE_BOOKS AS
SELECT t.transaction_id, m.full_name, m.email, b.title, t.due_date
FROM LOAN_TRANSACTION t
JOIN MEMBER m ON t.member_id = m.member_id
JOIN BOOK b ON t.book_id = b.book_id
WHERE t.return_date IS NULL AND t.due_date < CURRENT_DATE;
