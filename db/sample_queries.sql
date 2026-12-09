-- Sample Queries synchronized with MEMBER, BOOK, and LOAN_TRANSACTION schema

SELECT member_id, full_name, email, registration_date
FROM MEMBER;

SELECT book_id, title, author, isbn, is_available
FROM BOOK
WHERE is_available = TRUE;

SELECT t.transaction_id, m.full_name, b.title, t.issue_date, t.due_date, t.status
FROM LOAN_TRANSACTION t
JOIN MEMBER m ON t.member_id = m.member_id
JOIN BOOK b ON t.book_id = b.book_id;

SELECT transaction_id, member_id, book_id, due_date
FROM LOAN_TRANSACTION
WHERE return_date IS NULL AND due_date < CURRENT_DATE;
