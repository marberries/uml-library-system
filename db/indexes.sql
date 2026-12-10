-- Performance Indexes Supporting NFR2 (Fast Catalog & Overdue Lookups)

CREATE INDEX IF NOT EXISTS idx_book_isbn ON BOOK(isbn);
CREATE INDEX IF NOT EXISTS idx_book_availability ON BOOK(is_available);
CREATE INDEX IF NOT EXISTS idx_member_email ON MEMBER(email);
CREATE INDEX IF NOT EXISTS idx_loan_status_due ON LOAN_TRANSACTION(status, due_date);
