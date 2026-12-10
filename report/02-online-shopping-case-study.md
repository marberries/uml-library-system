# 2. Reference Case Study: Online Shopping System

## 2.1 Behavioral Analysis (Use Case Model)
The Online Shopping platform separates unauthenticated browsing from authenticated purchasing:
- **Primary Actor:** Web Customer interacts with `View Items`, `Make Purchase`, and `Client Register`.
- **Secondary Actors:** External Identity Provider (`Customer Authentication`), Credit Payment Service, and PayPal (`Payment`).
- **Dependencies:** `Search Items`, `Browse Catalog`, `Add to Shopping Cart`, and `Add to Wish List` extend `View Items` (`<<extend>>`). `Make Purchase` unconditionally includes `Checkout`, which in turn includes `Customer Authentication` and `Payment` (`<<include>>`).

## 2.2 Structural Analysis (Domain Class Model)
- **Lifecycle Composition:** `Account` owns `ShoppingCart` (`1` to `1`) and `Order` (`1` to `0..*`) via strong composition.
- **Order Composition:** `Order` aggregates `LineItem` (`1` to `0..*`), where each `LineItem` references a catalog `Product` (`0..*` to `1`) and records historical unit price and quantity.
