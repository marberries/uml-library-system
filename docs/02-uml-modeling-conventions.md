# UML 2.5 & ERD Modelling Conventions

## Use Case Diagram Rules
- **System Boundary:** Rectangular container enclosing all internal functional use cases.
- **Primary Actors:** Placed on the left side (`Web Customer`, `Librarian`, `Member`).
- **Secondary Actors:** Placed on the right side (`PayPal`, `System Admin`).
- **Relationships:** Solid lines for actor associations; dashed arrows with `<<include>>` for mandatory sub-flows and `<<extend>>` for optional extensions.

## Class Diagram Rules
- **Visibility:** `-` for private attributes, `+` for public methods.
- **Multiplicity:** Explicit cardinality on both ends (`1`, `0..1`, `0..*`, `1..*`).
- **Composition vs. Association:** Filled diamond for strict lifecycle ownership (`Account` to `ShoppingCart`); plain lines for independent domain references.

## ERD Notation Rules
- **Notation:** Crow's Foot notation separating entity keys (`PK`, `FK`) from descriptive attributes.
- **Normalization:** Third Normal Form (3NF) eliminating repeating groups and transitive dependencies.
