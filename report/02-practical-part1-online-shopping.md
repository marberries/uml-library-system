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
