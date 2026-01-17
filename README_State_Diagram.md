# Mobile Store System - UML State Diagram

## File
**`Mobile_Store_UML_State_Diagram.puml`** - Complete state diagrams for all key processes

## What is a State Diagram?

A **State Diagram** shows:
- **Different states** an object can be in
- **Transitions** between states
- **Events/actions** that trigger transitions
- **Lifecycle** of objects in the system

## State Diagrams Included

### 1. Order Lifecycle State Machine
Shows the complete order processing flow:
- **Pending** → Order placed, waiting for admin confirmation
- **Confirmed** → Admin confirmed, ready for processing
- **Processing** → Order being prepared
- **Shipped** → Order dispatched
- **Delivered** → Order completed
- **Cancelled** → Order cancelled (can happen at early stages)

**Key Transitions:**
- Order placed → Pending
- Admin confirms → Confirmed
- Start processing → Processing
- Dispatch → Shipped
- Delivery → Delivered

### 2. User Session State Machine
Shows user authentication and session management:
- **LoggedOut** → No active session
- **Authenticating** → Validating credentials
- **LoggedIn** → Active session (Admin or User)

**Key Transitions:**
- Login/Register → Authenticating
- Authentication success → LoggedIn (role-based)
- Authentication failure → LoggedOut
- Logout → LoggedOut

### 3. Shopping Process State Machine
Shows the user shopping flow:
- **BrowsingProducts** → Viewing product list
- **ViewingProductDetails** → Product detail page
- **AddingToCart** → Selecting items
- **Checkout** → Entering details
- **OrderPlaced** → Order submitted

**Key Transitions:**
- Select product → View details
- Add to cart → Checkout
- Submit order → Order placed
- Can navigate back at any stage

### 4. Product Management State Machine
Shows admin product management:
- **ProductList** → View all products
- **CreatingProduct** → Adding new product
- **EditingProduct** → Modifying product
- **ProductActive** → Product available
- **ProductInactive** → Product hidden

**Key Transitions:**
- Add product → Creating
- Edit product → Editing
- Save → Active
- Deactivate → Inactive

### 5. Authentication Flow State Machine
Shows detailed authentication process:
- **LoginPage** → Login form
- **RegisterPage** → Registration form
- **Validating** → Checking credentials
- **Authenticated** → Success
- **Error** → Failure state

**Key Transitions:**
- Submit login → Validating
- Submit register → Validating
- Success → Authenticated
- Failure → Error → Retry

## How to View

### Online (Easiest)
1. Go to http://www.plantuml.com/plantuml/uml/
2. Open `Mobile_Store_UML_State_Diagram.puml`
3. Copy all content and paste
4. Diagram renders automatically

### VS Code
1. Install "PlantUML" extension
2. Open the `.puml` file
3. Press `Alt+D` (Windows) or `Cmd+D` (Mac)

## State Diagram Elements

- **States**: Represented as rounded rectangles
- **Transitions**: Arrows showing state changes
- **Initial State**: `[*]` (filled circle)
- **Final State**: `[*]` (filled circle with border)
- **Nested States**: States within states
- **Actions**: Activities within states

## Use Cases

- Understanding system behavior
- Documenting business processes
- Identifying state transitions
- Debugging state-related issues
- Planning state management
- System design and validation

## Key Features Shown

✅ **Order Processing** - Complete order lifecycle  
✅ **User Sessions** - Authentication and role management  
✅ **Shopping Flow** - User journey through the store  
✅ **Product Management** - Admin product operations  
✅ **Authentication** - Login/Register flow  

## State Transitions Summary

| From State | To State | Trigger |
|------------|----------|---------|
| Pending | Confirmed | Admin confirms |
| Pending | Cancelled | Admin/User cancels |
| Confirmed | Processing | Start processing |
| Processing | Shipped | Dispatch order |
| Shipped | Delivered | Delivery completed |
| LoggedOut | Authenticating | Login/Register |
| Authenticating | LoggedIn | Auth success |
| BrowsingProducts | ViewingProductDetails | Select product |
| ViewingProductDetails | Checkout | Buy now |
| Checkout | OrderPlaced | Submit order |
