# Mobile Store System - UML Activity Diagram

## File
**`Mobile_Store_UML_Activity_Diagram.puml`** - Complete activity diagrams for all key processes

## What is an Activity Diagram?

An **Activity Diagram** shows:
- **Flow of activities** in a system
- **Decision points** (if/else conditions)
- **Parallel activities** (partitions)
- **Control flow** from start to end
- **Business processes** and workflows

## Activity Diagrams Included

### 1. User Login Activity
Shows the complete login process flow:
- Input validation
- Firebase authentication
- Role-based routing
- Error handling

**Key Decision Points:**
- Input fields empty?
- Email valid?
- Authentication successful?
- Role is admin/user?

**Flow:**
1. User enters credentials
2. Validate input
3. Authenticate with Firebase
4. Get user role
5. Navigate based on role

### 2. Order Placement Activity
Shows the order placement workflow:
- Product selection
- Form filling
- Validation
- Order creation
- Product stats update

**Key Decision Points:**
- Form valid?
- User logged in?

**Parallel Activities:**
- Update product order counts

**Flow:**
1. View product details
2. Enter shipping information
3. Validate form
4. Create order
5. Update product statistics
6. Show success

### 3. Product Browsing Activity
Shows product browsing and filtering:
- Product loading
- Filtering options
- Sorting
- Product details
- Recommendations

**Key Decision Points:**
- Category selected?
- Brand selected?
- Sort option selected?
- User clicks product?
- User clicks "Buy Now"?

**Parallel Activities:**
- Filter by category/brand
- Sort products
- Get recommendations

**Flow:**
1. Load products
2. Apply filters
3. Display products
4. View product details
5. Show recommendations

### 4. Admin Product Management Activity
Shows admin product operations:
- Add product
- Update product
- Delete product
- Image upload

**Key Decision Points:**
- Action selected? (Add/Update/Delete)
- Category is "Accessories"?
- Form valid?

**Parallel Activities:**
- Image upload to Firebase Storage

**Flow:**
1. Access admin panel
2. Select action
3. Fill/modify product form
4. Upload image
5. Save to Firestore

### 5. User Registration Activity
Shows user registration:
- Form validation
- Account creation
- Role assignment
- User document creation

**Key Decision Points:**
- Mobile valid?
- Email valid?
- Password valid?
- Passwords match?
- Account creation successful?
- First user?

**Flow:**
1. Fill registration form
2. Validate all fields
3. Create Firebase account
4. Check if first user (admin)
5. Create user document
6. Navigate to login

## How to View

### Online (Easiest)
1. Go to http://www.plantuml.com/plantuml/uml/
2. Open `Mobile_Store_UML_Activity_Diagram.puml`
3. Copy all content and paste
4. Diagram renders automatically

### VS Code
1. Install "PlantUML" extension
2. Open the `.puml` file
3. Press `Alt+D` (Windows) or `Cmd+D` (Mac)

## Activity Diagram Elements

- **Start Node**: Filled circle (beginning)
- **End Node**: Filled circle with border (end)
- **Activity**: Rounded rectangle (action)
- **Decision**: Diamond (if/else)
- **Merge**: Diamond (combine flows)
- **Fork/Join**: Horizontal bar (parallel activities)
- **Partition**: Swimlane (grouped activities)
- **Note**: Additional information

## Key Features Shown

✅ **Control Flow** - Sequential and parallel activities  
✅ **Decision Points** - Conditional logic  
✅ **Validation** - Input validation flows  
✅ **Error Handling** - Error paths and recovery  
✅ **Parallel Processing** - Concurrent activities  
✅ **Business Logic** - Complete workflows  

## Use Cases

- Understanding business processes
- Documenting workflows
- System design
- Process optimization
- Team communication
- Testing scenarios
- User journey mapping

## Key Patterns Shown

1. **Linear Flow**: Sequential activities
2. **Conditional Flow**: Decision points with branches
3. **Parallel Flow**: Concurrent activities (partitions)
4. **Validation Flow**: Input validation before processing
5. **Error Flow**: Alternative paths for errors

## Activity Flow Summary

| Activity | Start | End | Key Decisions |
|----------|-------|-----|---------------|
| Login | User opens app | Dashboard display | Auth success, Role check |
| Order Placement | View product | Order created | Form valid, User logged in |
| Browsing | Access products | View details | Filters, Product selection |
| Product Management | Admin login | Product saved | Action type, Form valid |
| Registration | Navigate to register | Login page | All validations, First user |
