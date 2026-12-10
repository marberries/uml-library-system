-- Automated Integrity Triggers for Book Availability

CREATE TRIGGER IF NOT EXISTS trg_mark_book_issued
AFTER INSERT ON LOAN_TRANSACTION
WHEN NEW.return_date IS NULL
BEGIN
    UPDATE BOOK SET is_available = FALSE WHERE book_id = NEW.book_id;
END;

CREATE TRIGGER IF NOT EXISTS trg_mark_book_returned
AFTER UPDATE OF return_date ON LOAN_TRANSACTION
WHEN NEW.return_date IS NOT NULL
BEGIN
    UPDATE BOOK SET is_available = TRUE WHERE book_id = NEW.book_id;
END;
