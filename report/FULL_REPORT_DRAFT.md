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


---

# 4. Conclusion and References

## 4.1 Conclusion
Applying UML and relational modelling prior to implementation provides a consistent blueprint that aligns stakeholder expectations with database constraints. Analyzing the Online Shopping reference model demonstrated how behavioral Use Case diagrams separate user goals from external service dependencies, while structural Class diagrams capture domain ownership and multiplicity rules. Translating these principles into the Library Management System (Task 5) ensured full traceability across all five functional requirements and four non-functional constraints, preventing duplicate book identifiers and guaranteeing accurate circulation tracking.

## 4.2 References
1. Object Management Group (OMG). *Unified Modeling Language (UML) Specification, Version 2.5.1*. Available at: https://www.omg.org/spec/UML/2.5.1/
2. Fakhroutdinov, K. *UML Diagrams — Online Shopping UML Diagram Examples*. Available at: https://www.uml-diagrams.org/examples/online-shopping-example.html
3. Fowler, M. *UML Distilled: A Brief Guide to the Standard Object Modeling Language* (3rd Edition). Addison-Wesley Professional.
4. Visual Paradigm. *Online UML and ERD Modelling Tool Documentation*. Available at: https://www.visual-paradigm.com/


---

