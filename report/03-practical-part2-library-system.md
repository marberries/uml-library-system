# 2.2 Practical Part II: Library Management System (Task 5)

## Use Case Diagram Description
The system boundary encloses seven core use cases interacting with three actors:
- **Librarian:** Executes `Manage Books`, `Manage Members`, `Issue Book`, `Return Book`, and `Generate Overdue Report`.
- **Member:** Searches catalog availability (`Display Book Availability`) and initiates borrowing or return requests.
- **System Admin:** Handles `Maintain Users & Backups`.
- **Include Dependency:** `Issue Book` includes `Display Book Availability` to guarantee that unavailable copies cannot be lent out twice.

## Class Diagram Description
The static object model centers on three domain classes:
- **Book:** Encapsulates `bookId`, `title`, `author`, `isbn`, and `isAvailable`, providing CRUD operations and availability checks.
- **Member:** Stores borrower profile attributes (`memberId`, `fullName`, `email`, `phone`, `registrationDate`).
- **Transaction:** Records loan lifecycle timestamps (`issueDate`, `dueDate`, `returnDate`) and `status`, linking one `Member` (1..0..*) and one `Book` (1..0..*).

## Entity-Relationship Diagram (ERD) Description
The relational schema translates the class model into three normalized tables: `MEMBER (1) -- (M) TRANSACTION (M) -- (1) BOOK`. Primary keys (`member_id`, `book_id`, `transaction_id`) enforce entity uniqueness, while foreign keys in `TRANSACTION` maintain referential integrity across all lending records.
