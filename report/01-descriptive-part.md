# 1. Descriptive Part: Importance of Modelling and Role of UML

## 1.1 Importance of Modelling in Software Engineering
Software modelling is the process of creating abstract representations of a software system before full-scale implementation begins. Complex systems involve multiple stakeholders, business rules, and data dependencies that are difficult to validate through plain text alone. Visual models help teams detect architectural flaws early, reduce development costs, and establish an unambiguous communication bridge between clients, analysts, and developers.

## 1.2 Role of Unified Modeling Language (UML)
Unified Modeling Language (UML 2.5) is the industry-standard visual notation maintained by the Object Management Group (OMG) for specifying, visualizing, and documenting software artifacts. UML separates system design into two complementary perspectives:
- **Behavioral Diagrams** capture dynamic interactions and system functionality from the user perspective. In this project, the **Use Case Diagram** defines system boundaries, external actors, and core functional scenarios.
- **Structural Diagrams** represent the static organization of data and software components. The **Class Diagram** models domain entities, attributes, operations, and relationships such as association, aggregation, and composition.

## 1.3 Relationship Between Class Diagrams and ERD
While a UML Class Diagram models object-oriented structure including both state (attributes) and behavior (methods), an Entity-Relationship Diagram (ERD) focuses strictly on persistent relational storage. Combining both views ensures seamless mapping from domain logic to database tables, primary keys (PK), foreign keys (FK), and referential integrity constraints.
