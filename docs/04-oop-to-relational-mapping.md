# Object-Oriented to Relational Mapping Rules

## 1. Entity Mapping
- Domain class `Book` maps directly to table `BOOK` with `book_id` promoted to `PRIMARY KEY`.
- Domain class `Member` maps to table `MEMBER` with `member_id` as `PRIMARY KEY` and `UNIQUE` constraint on `email`.
- Associative domain class `Transaction` maps to `LOAN_TRANSACTION` resolving the many-to-many interaction between `Member` and `Book`.

## 2. Relationship & Multiplicity Translation
- `Member (1) -- (0..*) Transaction` translates into foreign key `LOAN_TRANSACTION.member_id -> MEMBER.member_id`.
- `Book (1) -- (0..*) Transaction` translates into foreign key `LOAN_TRANSACTION.book_id -> BOOK.book_id`.

## 3. Data Type Normalization
- UML `String` attributes map to bounded `VARCHAR(n)` columns.
- UML `Date` attributes map to SQL `DATE` columns (`return_date` remains nullable until check-in).
- UML `Boolean` flag `isAvailable` maps to `BOOLEAN NOT NULL DEFAULT TRUE`.
