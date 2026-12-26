# UML System Modelling: Online Shopping & Library Management System

**Course:** Software Engineering  
**Project Type:** Team Coursework Report (8–10 Pages)  
**Selected Task:** Task 5 — Library Management System  
**Reference Case Study:** Online Shopping (uml-diagrams.org)  

---

## Abstract
This report examines how software modelling connects requirements with system design. The descriptive part explains the purpose of modelling and introduces UML diagrams used to represent system behaviour and structure. The first practical part analyses an Online Shopping example through a use case diagram and a domain class diagram. The second practical part applies these modelling ideas to a hypothetical Library Management System. It identifies the system's stakeholders and requirements, then describes its use cases, domain classes, and stored data through a use case diagram, a class diagram, and an Entity-Relationship Diagram (ERD). The models provide a design description for review before implementation; they do not represent a completed application.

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
   - 3.5 Model Assumptions and Constraints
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

# 2.1 Practical Part I: Analysis of Online Shopping Example

## 2.1.1 System Overview
The **Online Shopping** case study from `uml-diagrams.org` models a standard web-based e-commerce platform supporting catalog browsing, user registration, shopping cart management, order checkout, and external payment settlement. Selecting one behavioral diagram (**Use Case Diagram**) and one structural diagram (**Domain Class Diagram**) mirrors the dual architectural perspective required for the target system in Part II.2.

## 2.1.2 Use Case Diagram Analysis
The behavioural model captures interactions between external roles and core retail workflows across the web application boundary:

- **Actors:**
  - `Web Customer` (Primary Actor): Initiates catalog exploration, account registration, and purchasing workflows.
  - `External Identity Provider` (Secondary System): Handles Single Sign-On (SSO) authentication.
  - `External Credit Payment Service` & `PayPal` (Secondary Systems): Authorize and process financial transactions.
- **Top-Level Use Cases:** `View Items`, `Make Purchase`, and `Client Register` represent primary customer goals.
- **Extension Relationships (`<<extend>>`):** `Search Items`, `Browse Catalog`, `View Recommended Items`, `Add to Shopping Cart`, and `Add to Wish List` are modelled as optional behaviours related to `View Items`. Authentication is included by the recommendation and wish-list use cases. These links describe the assumptions in the reference diagram; each should be checked against the intended customer workflow because an `extend` relationship is conditional, not a general synonym for "happens after."
- **Inclusion Relationships (`<<include>>`):** `Make Purchase` strictly includes `Checkout`, which in turn includes `Customer Authentication` (via login form, remember-me cookie, or external SSO) and `Payment`.

The source diagram also draws an `<<extend>>` link from `View Items` to `Make Purchase`. Under UML notation, the arrow points from the extending use case to the use case being extended. As drawn, this says that viewing items conditionally extends making a purchase. The intended meaning is unclear, so the relationship should be removed or corrected before the diagram is treated as final. `View Items` and `Make Purchase` can also be presented as separate customer goals without a relationship between them.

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

Separating `LineItem` from `Product` allows each cart or order entry to keep its own quantity and price. The price can serve as the recorded unit price for an order even if the catalogue price later changes. The model also uses composition between `Account` and `ShoppingCart`, `Account` and `Order`, and `Order` and `LineItem`; `ShoppingCart` and `LineItem` use shared aggregation. One detail remains unspecified: the diagram does not show whether a cart line item is transferred into an order at checkout or whether checkout creates a separate order line item.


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
- **Security:** Book and member administration is restricted to authorized librarians. Members may participate in circulation workflows, while the system must define whether they can enter issue or return information directly or whether a librarian records those actions.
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

The association lines connect both `Member` and `Librarian` to `Issue Book` and `Return Book`. This models both roles as participants in circulation, but it does not specify who operates the software during each action. A typical interpretation is that the member requests or returns a book and the librarian records the transaction. If the intended system allows members to complete these actions directly, that workflow should be stated explicitly. The include relationship requires an availability check; the rule that an unavailable item must not be issued is a business constraint that should be documented with the use case.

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

## 2.2.5 Model Assumptions and Constraints

The model treats each `BOOK` record as one individually lendable item. If several copies of the same title must be managed separately, the design should distinguish bibliographic information from physical copies, for example with `BOOK` and `BOOK_COPY` entities, and each loan should reference one copy.

Each loan references exactly one member and one book item. An active loan has no return date; a returned loan has a return date. The due date is used to identify overdue loans. The system should keep `is_available` consistent with active loan records and should prevent the same physical copy from having more than one active loan at a time.

The `status` field should use a defined set of values and remain consistent with the dates. Issue dates must not be later than due dates, and return dates must not precede issue dates. Since past transactions refer to books and members, removing a record should preserve the borrowing history; marking it inactive is safer than deleting it permanently. Authentication details, interface design, notifications, reservations, fines, and deployment are outside the current model.


---

# Conclusion & References

## Conclusion
This report used system modelling to connect requirements with a reviewable design. The Online Shopping example showed how a use case diagram describes customer goals and external services, while a class diagram describes the concepts and relationships that support those goals. It also demonstrated that UML relationship direction matters: `<<include>>` and `<<extend>>` express different dependencies and should match the intended workflow.

The Library Management System applies the same distinction to book circulation. Its use case model identifies the Member, Librarian, and System Admin and the functions associated with them. Its class model represents `Book`, `Member`, and `Transaction`; the ERD maps those concepts to `BOOK`, `MEMBER`, and `LOAN_TRANSACTION`, connected through primary and foreign keys. The issue, due, and return dates support circulation tracking, while the availability attribute represents the current state of a book item.

The model also records assumptions that should be resolved before implementation. Each book record currently represents one lendable copy; availability must agree with active loans; status values and date rules need to be enforced; and removed books must not erase the history of previous loans. The diagrams do not specify a user interface, deployment, notifications, reservations, or fines. The result is therefore a design specification for a hypothetical system, not a completed application. It gives a basis for discussion and future implementation while showing where the design needs further detail.

## References
1. Object Management Group (OMG), *OMG Unified Modeling Language (OMG UML), Version 2.5.1*, 2017.
2. M. Fowler, *UML Distilled: A Brief Guide to the Standard Object Modeling Language*, 3rd ed. Addison-Wesley, 2004.
3. A. Silberschatz, H. F. Korth, and S. Sudarshan, *Database System Concepts*, 7th ed. McGraw-Hill, 2019.
4. UML Diagrams, *UML Examples*, https://www.uml-diagrams.org/index-examples.html.


---

