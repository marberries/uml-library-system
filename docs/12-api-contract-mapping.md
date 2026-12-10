# UML Class Operations to REST API Contract Mapping

| Domain Class | UML Method | HTTP Endpoint | Payload / Parameters | Expected Response |
| :--- | :--- | :--- | :--- | :--- |
| `Book` | `+ addBook()` | `POST /api/v1/books` | `{ bookId, title, author, isbn }` | `201 Created` |
| `Book` | `+ checkAvailability()` | `GET /api/v1/books/{bookId}/availability` | Path param `bookId` | `200 OK { isAvailable }` |
| `Member` | `+ registerMember()` | `POST /api/v1/members` | `{ memberId, fullName, email, phone }` | `201 Created` |
| `Transaction` | `+ issueBook()` | `POST /api/v1/loans/issue` | `{ memberId, bookId, dueDate }` | `201 Created { transactionId }` |
| `Transaction` | `+ returnBook()` | `POST /api/v1/loans/return` | `{ bookId, returnDate }` | `200 OK { status: "RETURNED" }` |
| `Transaction` | `+ generateOverdueReport()` | `GET /api/v1/loans/overdue` | Query param `asOfDate` | `200 OK [Transaction]` |
