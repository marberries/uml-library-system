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
