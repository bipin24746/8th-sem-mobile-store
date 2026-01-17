# Mobile Store System - UML Sequence Diagram

## File
**`Mobile_Store_UML_Sequence_Diagram.puml`** - Complete sequence diagrams for all key interactions

## What is a Sequence Diagram?

A **Sequence Diagram** shows:
- **Interactions** between objects over time
- **Message flow** between components
- **Order** of operations
- **Lifelines** of objects
- **Alternative flows** (alt, opt, loop)

## Sequence Diagrams Included

### 1. User Login Sequence
Shows the complete login process:
- User enters credentials
- Validation of input
- Firebase Authentication
- Firestore role check
- Role-based navigation (Admin/User)

**Key Participants:**
- User (Actor)
- LoginPage
- FirebaseAuth
- FirebaseFirestore
- AdminHome / UserPage

**Flow:**
1. User enters email & password
2. LoginPage validates input
3. FirebaseAuth authenticates
4. Firestore retrieves user role
5. Navigate based on role

### 2. User Registration Sequence
Shows user registration process:
- Form validation
- Firebase account creation
- First user becomes admin
- User document creation in Firestore

**Key Participants:**
- User (Actor)
- RegisterPage
- FirebaseAuth
- FirebaseFirestore
- LoginPage

**Flow:**
1. User fills registration form
2. Validate form
3. Create Firebase account
4. Check if first user (admin role)
5. Create user document
6. Navigate to login

### 3. Order Placement Sequence
Shows complete order placement:
- Product selection
- Checkout form
- Order creation
- Product order count update

**Key Participants:**
- User (Actor)
- ProductDetailPage
- BuyNowPage
- DatabaseOrder
- FirebaseAuth
- FirebaseFirestore

**Flow:**
1. User views product
2. Navigate to checkout
3. Enter shipping details
4. Validate form
5. Create order in Firestore
6. Update product order counts
7. Show success message

### 4. Product Browsing Sequence
Shows product browsing flow:
- Product listing
- Product details view
- View tracking
- Recommendations

**Key Participants:**
- User (Actor)
- UserPage
- ProductsPage
- DatabaseProduct
- FirebaseFirestore
- ProductDetailPage

**Flow:**
1. Access user dashboard
2. Query products from Firestore
3. Display product list
4. Select product
5. Increment view count
6. Get recommendations
7. Display product details

### 5. Admin Adding Product Sequence
Shows admin product creation:
- Product form
- Image upload
- Product document creation

**Key Participants:**
- Admin (Actor)
- AdminHome
- AdminManageProducts
- AddProducts
- DatabaseProduct
- FirebaseStorage
- FirebaseFirestore

**Flow:**
1. Access admin dashboard
2. Navigate to add product
3. Fill product form
4. Upload image to Storage
5. Create product in Firestore
6. Show success

### 6. Admin Confirming Order Sequence
Shows order confirmation:
- View orders
- Confirm pending order
- Update order status

**Key Participants:**
- Admin (Actor)
- AdminHome
- ViewOrderPage
- FirebaseFirestore

**Flow:**
1. Access admin dashboard
2. View orders list
3. Confirm pending order
4. Update order status
5. Refresh list

## How to View

### Online (Easiest)
1. Go to http://www.plantuml.com/plantuml/uml/
2. Open `Mobile_Store_UML_Sequence_Diagram.puml`
3. Copy all content and paste
4. Diagram renders automatically

### VS Code
1. Install "PlantUML" extension
2. Open the `.puml` file
3. Press `Alt+D` (Windows) or `Cmd+D` (Mac)

## Sequence Diagram Elements

- **Actor**: External user (User, Admin)
- **Participant**: System components
- **Lifeline**: Vertical line showing object existence
- **Message**: Arrow showing communication
- **Activation Box**: Shows when object is active
- **Alt Block**: Alternative flows (if/else)
- **Loop Block**: Repeated operations
- **Note**: Additional information

## Key Interactions Shown

✅ **Authentication** - Login and Registration flows  
✅ **Order Processing** - Complete order placement  
✅ **Product Management** - Browsing and Admin operations  
✅ **Data Flow** - Firebase interactions  
✅ **Error Handling** - Validation and error paths  
✅ **Role-Based Access** - Admin vs User flows  

## Message Types

- **Synchronous**: Solid arrow with filled arrowhead
- **Return**: Dashed arrow
- **Asynchronous**: Solid arrow with open arrowhead
- **Self-call**: Arrow pointing back to same lifeline

## Use Cases

- Understanding system interactions
- Documenting API calls
- Debugging communication flows
- System design validation
- Team communication
- Testing scenarios

## Key Patterns Shown

1. **Request-Response**: Synchronous calls with return values
2. **Streaming**: Real-time data updates (product list)
3. **Validation**: Input validation before processing
4. **Error Handling**: Alternative flows for errors
5. **State Updates**: Database updates after operations
