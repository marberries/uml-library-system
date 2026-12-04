# Relational Database Schema & Validation

## Schema Overview
The database implements a normalized 3NF relational structure derived from the Library Management System Class Diagram:
- `MEMBER` (`member_id` PK, `full_name`, `email` UNIQUE, `phone`, `registration_date`)
- `BOOK` (`book_id` PK, `title`, `author`, `isbn`, `is_available`)
- `TRANSACTION` (`transaction_id` PK, `member_id` FK, `book_id` FK, `issue_date`, `due_date`, `return_date`, `status`)

## Integrity Constraints
1. **Entity Integrity:** Primary keys enforce unique identifiers across all members, books, and loan records.
2. **Referential Integrity:** Foreign keys on `TRANSACTION` prevent orphan loans for non-existent members or unregistered books.
3. **Domain Integrity:** `NOT NULL` and `CHECK` constraints enforce valid dates and circulation states (`ISSUED`, `RETURNED`, `OVERDUE`).
