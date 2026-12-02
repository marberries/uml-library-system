-- Sample Data & Verification Queries for Functional Requirements (FR1-FR5)

INSERT INTO members (member_id, full_name, email, phone, registration_date)
VALUES ('MEM-001', 'Jan Kowalski', 'jan.kowalski@example.com', '+48-500-100-200', '2026-10-01');

INSERT INTO books (book_id, title, author, isbn, is_available)
VALUES ('BK-001', 'UML Distilled', 'Martin Fowler', '978-0321193681', TRUE);

-- FR4: Check book availability status
SELECT book_id, title, author, is_available
FROM books
WHERE is_available = TRUE;

-- FR5: Generate overdue books report
SELECT t.transaction_id, m.full_name, b.title, t.due_date
FROM transactions t
JOIN members m ON m.member_id = t.member_id
JOIN books b ON b.book_id = t.book_id
WHERE t.return_date IS NULL
  AND t.due_date < CURRENT_DATE;
