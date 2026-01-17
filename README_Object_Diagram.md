# Mobile Store System - UML Object Diagram

## Files

1. **`Mobile_Store_UML_Object_Diagram.puml`** - Complete object diagram showing runtime instances
2. **`Mobile_Store_UML_Object_Diagram_Simple.puml`** - Simplified scenario-based object diagram

## What is an Object Diagram?

An **Object Diagram** shows:
- **Instances** of classes at a specific point in time
- **Actual values** of attributes
- **Runtime relationships** between objects
- **System state** during execution

Unlike class diagrams (which show structure), object diagrams show **snapshots** of the running system.

## Key Scenarios Shown

### Scenario 1: User Browsing Products
- User viewing multiple products
- Product objects with actual data (prices, views, orders)

### Scenario 2: Order Placement
- User creating an order
- Order containing multiple order items
- Relationships between user, order, and products

### Scenario 3: Admin Managing Products
- Admin creating new products
- Database service managing product collection

### Scenario 4: Product Recommendations
- Product detail page showing recommendations
- Relevance scoring based on brand/category matching

## How to View

### Online (Easiest)
1. Go to http://www.plantuml.com/plantuml/uml/
2. Copy the `.puml` file content
3. Paste and view the diagram

### VS Code
1. Install "PlantUML" extension
2. Open the `.puml` file
3. Press `Alt+D` (Windows) or `Cmd+D` (Mac)

## Object Diagram vs Class Diagram

| Class Diagram | Object Diagram |
|--------------|----------------|
| Shows structure | Shows runtime instances |
| Abstract design | Concrete examples |
| Classes and methods | Objects with values |
| "What can exist" | "What exists now" |

## Example Objects in the Diagram

- **user1**: Active user session with ID and credentials
- **product1**: iPhone 15 Pro with actual price and statistics
- **order1**: Pending order with specific items and total
- **admin1**: Admin user managing the system
- **dbProduct**: Database service instance managing products

## Use Cases

- Understanding system behavior at runtime
- Debugging and tracing object relationships
- Documenting specific scenarios
- Testing and validation
- System state visualization
