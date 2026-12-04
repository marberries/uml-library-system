# 2.2 Practical Part II: Library Management System (Task 5)

## 2.2.1 Stakeholders and Requirements Specification
The **Library Management System** automates book inventory tracking, borrower registration, lending circulation, and overdue monitoring. Based on the system specification, three primary stakeholders interact with the platform:
- **Librarian:** Manages the book catalog, registers new members, processes lending and return transactions, and generates overdue reports.
- **Member:** Searches catalog availability and borrows or returns books.
- **System Admin:** Maintains user accounts, role permissions, and database backups.

### Functional Requirements Coverage
- **FR1 (Catalog Management):** Add, edit, and remove book records in the library inventory.
- **FR2 (Borrower Registration):** Register and maintain library member profiles.
- **FR3 (Circulation Transactions):** Record book lending (`Issue Book`) and return (`Return Book`) events with issue, due, and return dates.
- **FR4 (Availability Tracking):** Display real-time availability status (`isAvailable`) for every book copy.
- **FR5 (Overdue Reporting):** Generate reports listing unreturned books whose due date has passed.

### Non-Functional Requirements Coverage
- **Security:** Administrative catalog and circulation functions are restricted exclusively to authenticated `Librarian` roles.
- **Reliability:** Atomic updates to transaction records and book availability flags prevent inventory discrepancies.
- **Usability:** Streamlined search and single-step checkout minimize clicks during front-desk operations.
- **Data Integrity:** Enforcing unique primary keys (`bookId`) prevents duplicate book identifiers across the database.

---

## 2.2.2 Use Case Diagram Description
The behavioral model encloses seven core use cases within the **Library Management System** boundary:
- **Librarian Associations:** Connected to `Manage Books`, `Manage Members`, `Issue Book`, `Return Book`, `Display Book Availability`, and `Generate Overdue Report`.
- **Member Associations:** Connected to `Display Book Availability`, `Issue Book`, and `Return Book`.
- **System Admin Associations:** Connected to `Maintain Users & Backups`.
- **Include Dependency (`<<include>>`):** `Issue Book` strictly includes `Display Book Availability`. Before any loan transaction is committed, the system automatically verifies that the requested book copy is currently available.

---

## 2.2.3 Class Diagram Description
The structural object-oriented model comprises three core domain classes connected by one-to-many associations (`Member 1 -- 0..* Transaction` and `Book 1 -- 0..* Transaction`):

| Class Name | Attributes (Private) | Operations (Public) | Responsibility |
| :--- | :--- | :--- | :--- |
| **Book** | `- bookId: String`<br>`- title: String`<br>`- author: String`<br>`- isbn: String`<br>`- isAvailable: Boolean` | `+ addBook(): void`<br>`+ updateDetails(): void`<br>`+ removeBook(): void`<br>`+ checkAvailability(): Boolean` | Represents physical catalog items and tracks real-time lending availability |
| **Member** | `- memberId: String`<br>`- fullName: String`<br>`- email: String`<br>`- phone: String`<br>`- registrationDate: Date` | `+ registerMember(): void`<br>`+ searchBook(): List<Book>`<br>`+ getActiveLoans(): List<Transaction>` | Stores registered borrower details and active borrowing history |
| **Transaction** | `- transactionId: String`<br>`- issueDate: Date`<br>`- dueDate: Date`<br>`- returnDate: Date`<br>`- status: String` | `+ issueBook(): void`<br>`+ returnBook(): void`<br>`+ isOverdue(): Boolean`<br>`+ generateOverdueReport(): List<Transaction>` | Captures the complete lifecycle of each book loan from issue to return |

---

## 2.2.4 Entity-Relationship Diagram (ERD) Description
To ensure persistent storage, the domain classes map directly into three normalized relational tables following the cardinality pattern `MEMBER (1) -- (M) TRANSACTION (M) -- (1) BOOK`:

| Table Name | Column Name | Data Type | Constraint | Description |
| :--- | :--- | :--- | :--- | :--- |
| **MEMBER** | `member_id` | `VARCHAR(20)` | `PRIMARY KEY` | Unique borrower identifier |
| | `full_name` | `VARCHAR(120)` | `NOT NULL` | Borrower full legal name |
| | `email` | `VARCHAR(120)` | `UNIQUE, NOT NULL` | Contact email address |
| | `phone` | `VARCHAR(30)` | `NULLABLE` | Contact telephone number |
| | `registration_date` | `DATE` | `NOT NULL` | Account creation date |
| **BOOK** | `book_id` | `VARCHAR(20)` | `PRIMARY KEY` | Unique inventory ID (prevents duplicate book IDs) |
| | `title` | `VARCHAR(200)` | `NOT NULL` | Book title |
| | `author` | `VARCHAR(120)` | `NOT NULL` | Primary author name |
| | `isbn` | `VARCHAR(20)` | `NOT NULL` | International Standard Book Number |
| | `is_available` | `BOOLEAN` | `NOT NULL` | Current circulation status (`TRUE` / `FALSE`) |
| **TRANSACTION** | `transaction_id` | `VARCHAR(20)` | `PRIMARY KEY` | Unique loan transaction identifier |
| | `member_id` | `VARCHAR(20)` | `FOREIGN KEY` | References `MEMBER(member_id)` |
| | `book_id` | `VARCHAR(20)` | `FOREIGN KEY` | References `BOOK(book_id)` |
| | `issue_date` | `DATE` | `NOT NULL` | Date the book was lent out |
| | `due_date` | `DATE` | `NOT NULL` | Scheduled return deadline |
| | `return_date` | `DATE` | `NULLABLE` | Actual return date (`NULL` while active) |
| | `status` | `VARCHAR(20)` | `NOT NULL` | Loan state (`ISSUED`, `RETURNED`, `OVERDUE`) |

Foreign key constraints on `TRANSACTION` guarantee referential integrity so that loans cannot be recorded for non-existent members or unregistered books.
