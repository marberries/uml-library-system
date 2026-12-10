-- Analytical & Audit SQL Queries for Library Operations

-- Count total, available, and currently issued books
SELECT
    COUNT(*) AS total_books,
    SUM(CASE WHEN is_available = TRUE THEN 1 ELSE 0 END) AS available_books,
    SUM(CASE WHEN is_available = FALSE THEN 1 ELSE 0 END) AS issued_books
FROM BOOK;

-- Top borrowers ranked by total historical loan transactions
SELECT m.member_id, m.full_name, COUNT(t.transaction_id) AS total_loans
FROM MEMBER m
LEFT JOIN LOAN_TRANSACTION t ON m.member_id = t.member_id
GROUP BY m.member_id, m.full_name
ORDER BY total_loans DESC;
