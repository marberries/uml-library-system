-- Sample Seed Data for Library Management System (Task 5)

INSERT INTO MEMBER (member_id, full_name, email, phone, registration_date) VALUES
('M001', 'Alice Kowalska', 'alice.kowalska@example.edu', '+48-501-100-200', '2026-09-01'),
('M002', 'Jan Nowak', 'jan.nowak@example.edu', '+48-502-300-400', '2026-09-15'),
('M003', 'Elena Ivanova', 'elena.ivanova@example.edu', '+48-503-500-600', '2026-10-02');

INSERT INTO BOOK (book_id, title, author, isbn, is_available) VALUES
('B001', 'UML Distilled', 'Martin Fowler', '978-0321193681', FALSE),
('B002', 'Clean Architecture', 'Robert C. Martin', '978-0134494166', TRUE),
('B003', 'Database System Concepts', 'Abraham Silberschatz', '978-0078022159', FALSE);

INSERT INTO LOAN_TRANSACTION (transaction_id, member_id, book_id, issue_date, due_date, return_date, status) VALUES
('T001', 'M001', 'B001', '2026-11-20', '2026-12-20', NULL, 'ISSUED'),
('T002', 'M002', 'B003', '2026-10-10', '2026-11-10', NULL, 'OVERDUE'),
('T003', 'M003', 'B002', '2026-10-05', '2026-10-25', '2026-10-22', 'RETURNED');
