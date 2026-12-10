# UML Class Diagram vs. Entity-Relationship Diagram (ERD)

| Dimension | UML Class Diagram | Entity-Relationship Diagram (ERD) |
| :--- | :--- | :--- |
| **Primary Focus** | Object-oriented domain structure, state, and behavior | Persistent relational storage, keys, and data integrity |
| **Core Building Blocks** | Classes with attributes and operational methods | Entities (tables) with typed columns and constraints |
| **Identifiers** | Object identity is implicit in runtime memory | Explicit `PRIMARY KEY`, `FOREIGN KEY`, and `UNIQUE` keys |
| **Relationship Semantics** | Association, aggregation, composition, generalization | Cardinality (`1:1`, `1:N`, `M:N`) resolved via foreign keys |
| **Normalization** | Not required; models domain abstractions directly | Strictly normalized (3NF) to prevent data anomalies |
