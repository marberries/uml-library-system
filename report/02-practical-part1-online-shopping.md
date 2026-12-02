# 2.1 Practical Part I: Analysis of Online Shopping Example

## System Overview
The Online Shopping model from uml-diagrams.org illustrates a typical e-commerce web platform supporting catalog browsing, user registration, cart management, checkout, and third-party payment processing.

## Use Case Diagram Analysis
- **Actors:** The primary actor is the `Web Customer`, supported by secondary external systems including `External Identity Provider` (single sign-on), `External Credit Payment Service`, and `PayPal`.
- **Core Use Cases:** `View Items`, `Make Purchase`, and `Client Register` represent top-level user goals.
- **Relationships:** `Search Items`, `Browse Catalog`, and `Add to Shopping Cart` extend `View Items` as optional customer actions. Conversely, `Make Purchase` strictly includes `Checkout`, which in turn includes `Customer Authentication` and `Payment` to enforce security and order settlement.

## Domain Class Diagram Analysis
- **Account & Identity:** Each `Customer` holds a single `Account` (1-to-1) and may optionally register as a `WebUser` (0..1) with states such as new, active, or blocked.
- **Cart & Order Composition:** `Account` owns one `ShoppingCart` and zero or more `Order` instances via composition.
- **Line Items & Products:** `LineItem` acts as an associative bridge linking `ShoppingCart` or `Order` to a catalog `Product`, storing specific item quantities and unit prices independently of future catalog price changes.
