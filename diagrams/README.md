# Complete UML & ERD Diagrams Inventory (15 Sources)

PlantUML files in this directory are the editable text sources for the diagrams. PNG files in `images/` are rendered figures used by the report. When a `.puml` file changes, regenerate its corresponding PNG before updating the report so the source and displayed diagram remain in sync.

## 1. Online Shopping Reference Models
- `01-online-shopping-usecase.puml` — Use Case Diagram (Actors, `<<include>>`, `<<extend>>`)
- `02-online-shopping-class.puml` — Domain Class Diagram (Composition & Multiplicity)
- `12-online-shopping-sequence-checkout.puml` — Sequence Diagram (Authentication & Payment)
- `13-online-shopping-activity-order.puml` — Activity Diagram (Cart to Order Workflow)
- `14-online-shopping-state-order.puml` — State Machine Diagram (Order Lifecycle)

## 2. Library Management System Models
- `03-library-usecase.puml` — Use Case Diagram (Librarian, Member, System Admin)
- `04-library-class.puml` — Class Diagram (`Book`, `Member`, `Transaction`)
- `05-library-erd.puml` — Entity-Relationship Diagram (3NF Relational Schema)
- `06-library-sequence-issue.puml` — Sequence Diagram (Issue Book Flow)
- `07-library-state-book.puml` — State Machine Diagram (Copy Availability States)
- `08-library-activity-circulation.puml` — Activity Diagram (Loan Decision Workflow)
- `09-library-component.puml` — Component Diagram (Layered Architecture)
- `10-library-deployment.puml` — Deployment Diagram (Client-Server Topology)
- `11-library-sequence-return.puml` — Sequence Diagram (Return Book Flow)
- `15-library-object-snapshot.puml` — Object Diagram (Runtime Loan Instance Snapshot)

## 3. Core Visual Paradigm PNG Exports (`diagrams/images/`)
Export diagrams `01` through `05` as 200% scale white-background PNGs for the 8-10 page report.

## Reading the library models together

- The use case diagram shows the Member, Librarian, and System Admin and the system functions available to them.
- The class diagram describes `Book`, `Member`, and `Transaction` and the multiplicities of their associations.
- The ERD maps those concepts to `BOOK`, `MEMBER`, and `LOAN_TRANSACTION`, using primary and foreign keys.
- The sequence and activity diagrams show the order of steps in issuing or returning a book; the class and ER diagrams do not specify that order.

The current use case model links both Member and Librarian to issue and return actions. The report should state whether members operate these functions directly or whether the librarian records the transaction on their behalf. The Online Shopping use case source also has a `View Items` to `Make Purchase` `<<extend>>` link whose direction should be reviewed before the model is treated as final.
