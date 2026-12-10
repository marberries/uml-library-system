# Database Normalization Proof (1NF to 3NF)

## 1. First Normal Form (1NF)
- All attributes in `MEMBER`, `BOOK`, and `LOAN_TRANSACTION` contain atomic scalar values.
- Repeating groups (such as multiple borrowed books inside a single member row) are eliminated by extracting `LOAN_TRANSACTION`.

## 2. Second Normal Form (2NF)
- Each table uses a single-column surrogate `PRIMARY KEY` (`member_id`, `book_id`, `transaction_id`).
- Because there are no composite primary keys, partial functional dependencies are impossible.

## 3. Third Normal Form (3NF)
- All non-key columns depend strictly on their respective primary key and have no transitive dependencies.
- Member contact info (`full_name`, `email`) resides solely in `MEMBER`, and book metadata (`title`, `author`, `isbn`) resides solely in `BOOK`, referenced via foreign keys in `LOAN_TRANSACTION`.
