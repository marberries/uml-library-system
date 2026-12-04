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
