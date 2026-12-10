# Abstract & System Scope

## Abstract
This report examines object-oriented and relational software modelling using UML 2.5 and Entity-Relationship Diagrams (ERD). It analyzes an e-commerce reference architecture (Online Shopping) and presents a complete structural, behavioral, and database specification for a Library Management System.

## Scope Boundaries
- **Included:** Role-based catalog administration, borrower registration, loan issuance and returns, real-time copy availability, overdue tracking, and 3NF relational DDL.
- **Excluded:** Financial fine payment gateways, inter-library external logistics, and physical barcode hardware drivers.


---

# UML System Modelling: Online Shopping & Library Management System

**Course:** Software Engineering  
**Project Type:** Individual Coursework Report (8–10 Pages)  
**Selected Task:** Task 5 — Library Management System  
**Reference Case Study:** Online Shopping (uml-diagrams.org)  

---

## Abstract
This report examines the role of visual system modelling in modern software engineering using Unified Modeling Language (UML 2.5) and Entity-Relationship Diagrams (ERD). The first part outlines theoretical foundations of structural and behavioral modelling. The practical section presents a detailed reverse-engineering analysis of the Online Shopping domain model and establishes a complete UML and relational database specification for a Library Management System covering catalog management, borrower registration, circulation tracking, and overdue reporting.

## Table of Contents
1. Descriptive Part: Importance of Modelling and Role of UML
2. Practical Part I: Analysis of Online Shopping System
   - 2.1 System Overview
   - 2.2 Use Case Diagram Analysis
   - 2.3 Domain Class Diagram Analysis
3. Practical Part II: Library Management System (Task 5)
   - 3.1 Stakeholders and Requirements Specification
   - 3.2 Use Case Diagram
   - 3.3 Class Diagram
   - 3.4 Entity-Relationship Diagram (ERD)
4. Conclusion and References


---

# 1. Descriptive Part: Importance of Modelling and Role of UML

## 1.1 Importance of Modelling in Software Engineering
Software modelling is the disciplined practice of constructing abstract, simplified representations of a software system prior to full-scale coding and deployment. Modern software systems coordinate multiple user roles, business rules, concurrent transactions, and persistent data structures that cannot be reliably validated through unstructured text specifications alone. Creating visual models early in the software development lifecycle provides four concrete engineering benefits:

1. **Early Defect Detection:** Ambiguities in requirements, missing edge cases, and conflicting data relationships are identified at the design stage, where corrections are significantly less expensive than refactoring production code.
2. **Shared Communication Language:** Visual diagrams bridge the gap between non-technical stakeholders, system analysts, database architects, and software developers using standardized symbols rather than vendor-specific code.
3. **Complexity Management:** Abstraction allows engineers to isolate specific architectural concerns—such as user workflows, object hierarchies, or database schemas—without getting overwhelmed by low-level implementation syntax.
4. **Long-Term Maintainability:** Up-to-date architectural models serve as living documentation that accelerates onboarding and reduces regression risks during future system extensions.

## 1.2 Role of Unified Modeling Language (UML 2.5)
Unified Modeling Language (UML), standardized by the Object Management Group (OMG), is the industry-standard visual notation for specifying, visualizing, constructing, and documenting software artifacts. UML is methodology-independent and organizes system views into two primary categories:

- **Behavioral Diagrams** capture dynamic system behavior, user goals, and state transitions over time. In this project, the **Use Case Diagram** defines the system boundary, external actors, and core functional scenarios, while supplementary **Sequence** and **State Machine** diagrams clarify interaction order and entity lifecycles.
- **Structural Diagrams** depict the static architecture of a system, including its entities, attributes, operations, and relationships. The **Class Diagram** serves as the primary structural blueprint, specifying domain classes, visibility modifiers, methods, and association multiplicities.

## 1.3 Class Diagram vs. Entity-Relationship Diagram (ERD)
Although UML Class Diagrams and Entity-Relationship Diagrams appear visually similar, they operate at different levels of abstraction:

| Criterion | UML Class Diagram | Entity-Relationship Diagram (ERD) |
| :--- | :--- | :--- |
| **Modelling Paradigm** | Object-oriented domain & application logic | Relational database persistence |
| **Core Elements** | Classes, attributes, operations (methods) | Tables (entities), columns, data types |
| **Key Constraints** | Visibility (public/private), multiplicity, composition | Primary Keys (PK), Foreign Keys (FK), UNIQUE, CHECK |
| **Behavior Representation** | Explicitly modelled via class methods | Not represented (handled by application or SQL queries) |

Combining both diagrams ensures seamless traceability from object-oriented domain design to a normalized relational schema.


---

# 1. Introduction & Theoretical Foundations

## 1.1 Role of Modelling in Software Engineering
Software modelling provides an abstract blueprint before implementation begins, reducing architectural defects, clarifying functional boundaries, and aligning stakeholders on system behavior and data structures.

## 1.2 Overview of UML 2.5
Unified Modeling Language (UML 2.5) standardizes visual software specification across two complementary dimensions:
- **Structural Diagrams:** Capture static architecture, classes, attributes, methods, and relationships (Class Diagram, Object Diagram, Component Diagram, Deployment Diagram).
- **Behavioral Diagrams:** Capture dynamic interactions, user workflows, and state transitions (Use Case Diagram, Sequence Diagram, Activity Diagram, State Machine Diagram).


---

# 2. Reference Case Study: Online Shopping System

## 2.1 Behavioral Analysis (Use Case Model)
The Online Shopping platform separates unauthenticated browsing from authenticated purchasing:
- **Primary Actor:** Web Customer interacts with `View Items`, `Make Purchase`, and `Client Register`.
- **Secondary Actors:** External Identity Provider (`Customer Authentication`), Credit Payment Service, and PayPal (`Payment`).
- **Dependencies:** `Search Items`, `Browse Catalog`, `Add to Shopping Cart`, and `Add to Wish List` extend `View Items` (`<<extend>>`). `Make Purchase` unconditionally includes `Checkout`, which in turn includes `Customer Authentication` and `Payment` (`<<include>>`).

## 2.2 Structural Analysis (Domain Class Model)
- **Lifecycle Composition:** `Account` owns `ShoppingCart` (`1` to `1`) and `Order` (`1` to `0..*`) via strong composition.
- **Order Composition:** `Order` aggregates `LineItem` (`1` to `0..*`), where each `LineItem` references a catalog `Product` (`0..*` to `1`) and records historical unit price and quantity.


---

# 2.1 Practical Part I: Analysis of Online Shopping Example

## 2.1.1 System Overview
The **Online Shopping** case study from `uml-diagrams.org` models a standard web-based e-commerce platform supporting catalog browsing, user registration, shopping cart management, order checkout, and external payment settlement. Selecting one behavioral diagram (**Use Case Diagram**) and one structural diagram (**Domain Class Diagram**) mirrors the dual architectural perspective required for the target system in Part II.2[cite: 1].

## 2.1.2 Use Case Diagram Analysis
The behavioral model captures interactions between external roles and core retail workflows across the web application boundary:

- **Actors:**
  - `Web Customer` (Primary Actor): Initiates catalog exploration, account registration, and purchasing workflows.
  - `External Identity Provider` (Secondary System): Handles Single Sign-On (SSO) authentication.
  - `External Credit Payment Service` & `PayPal` (Secondary Systems): Authorize and process financial transactions.
- **Top-Level Use Cases:** `View Items`, `Make Purchase`, and `Client Register` represent primary customer goals.
- **Extension Relationships (`<<extend>>`):** `Search Items`, `Browse Catalog`, `View Recommended Items`, `Add to Shopping Cart`, and `Add to Wish List` extend `View Items` as optional customer actions. Notably, adding items to a cart can be performed anonymously, whereas viewing recommendations or saving a wish list triggers mandatory authentication.
- **Inclusion Relationships (`<<include>>`):** `Make Purchase` strictly includes `Checkout`, which in turn includes `Customer Authentication` (via login form, remember-me cookie, or external SSO) and `Payment`.

## 2.1.3 Domain Class Diagram Analysis
The structural domain model establishes core business entities, ownership rules, and association multiplicities:

| Class / Entity | Key Attributes | Structural Role & Multiplicity |
| :--- | :--- | :--- |
| **Customer** | `id: String` | Linked 1-to-1 with `Account`; optionally registers as `WebUser` (`0..1`) |
| **WebUser** | `loginId: String`, `state: UserState` | Represents online credentials with lifecycle states (`new`, `active`, `blocked`, `banned`) |
| **Account** | `id: String`, `billingAddress: String` | Owns exactly one `ShoppingCart` (`1`) and zero or more `Order` instances (`0..*`) via composition |
| **ShoppingCart** | `created: Date` | Temporary container aggregating `LineItem` entries (`0..*`) prior to checkout |
| **Order** | `number: String`, `ordered: Date`, `status: OrderStatus` | Persistent purchase record composed of `LineItem` entries (`0..*`) and linked to `Payment` (`0..*`) |
| **LineItem** | `quantity: Integer`, `price: Decimal` | Associative bridge connecting a cart or order to a `Product` (`1`), preserving historical unit prices |
| **Product** | `id: String`, `name: String`, `supplier: String` | Catalog item referenced by zero or more `LineItem` records (`0..*`) |
| **Payment** | `id: String`, `paid: Date`, `total: Decimal` | Financial settlement record associated with an `Account` (`1`) and optionally an `Order` (`0..1`) |

Separating `LineItem` from `Product` prevents historical order totals from changing if catalog prices are updated later, while composition between `Account` and `ShoppingCart` guarantees that carts cannot exist without a parent account.


---

# 3. Target System Design: Library Management System

## 3.1 Functional & Non-Functional Scope
- **FR1–FR2 (Administration):** Librarian manages catalog records (`BOOK`) and registers borrowers (`MEMBER`).
- **FR3–FR4 (Circulation):** Librarian and Member check real-time availability (`BOOK.is_available`) and process book loans and returns (`LOAN_TRANSACTION`).
- **FR5 (Reporting):** System identifies unreturned copies past `due_date` via `V_OVERDUE_BOOKS`.
- **NFR1–NFR5:** Enforced through RBAC permissions, B-Tree indexes, layered components, and 3NF relational keys.

## 3.2 Structural, Behavioral & Data Models
- **Class Diagram (`04-library-class.puml`):** Defines `Book`, `Member`, and `Transaction` with explicit visibility (`-`/`+`) and `1` to `0..*` multiplicities.
- **Relational ERD (`05-library-erd.puml`):** Resolves object associations into `MEMBER`, `BOOK`, and `LOAN_TRANSACTION` normalized to Third Normal Form (3NF).


---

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


---

# Conclusion & References

## Conclusion
System modelling with UML 2.5 and Entity-Relationship Diagrams bridges business requirements and physical database implementation. Analyzing the Online Shopping domain established reusable patterns for actor boundaries, `<<include>>` / `<<extend>>` dependencies, and multiplicity constraints. Applying these principles to the Library Management System produced a cohesive blueprint spanning behavioral diagrams, structural class models, and a normalized 3NF SQL schema.

## References
1. Object Management Group (OMG), *OMG Unified Modeling Language (OMG UML), Version 2.5.1*, 2017.
2. M. Fowler, *UML Distilled: A Brief Guide to the Standard Object Modeling Language*, 3rd ed. Addison-Wesley, 2004.
3. A. Silberschatz, H. F. Korth, and S. Sudarshan, *Database System Concepts*, 7th ed. McGraw-Hill, 2019.


---

