-- Validation and Reporting Queries for Library Management System

-- FR4: Check real-time book availability
SELECT book_id, title, author, isbn, is_available
FROM BOOK
WHERE is_available = TRUE
ORDER BY title;

-- FR3: View active loans joined with member and book details
SELECT t.transaction_id, m.full_name, b.title, t.issue_date, t.due_date, t.status
FROM LOAN_TRANSACTION t
JOIN MEMBER m ON t.member_id = m.member_id
JOIN BOOK b ON t.book_id = b.book_id
WHERE t.return_date IS NULL;

-- FR5: Generate overdue report for unreturned books past due date
SELECT t.transaction_id, m.full_name, m.email, b.title, t.due_date
FROM LOAN_TRANSACTION t
JOIN MEMBER m ON t.member_id = m.member_id
JOIN BOOK b ON t.book_id = b.book_id
WHERE t.return_date IS NULL AND t.due_date < CURRENT_DATE;
