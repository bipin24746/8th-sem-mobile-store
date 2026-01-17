# Mobile Store System - UML Component Diagram

## File
**`Mobile_Store_UML_Component_Diagram.puml`** - Complete component diagram showing system architecture

## What is a Component Diagram?

A **Component Diagram** shows:
- **Physical components** of the system
- **Interfaces** provided by components
- **Dependencies** between components
- **System architecture** and structure
- **External services** and integrations

## Components Included

### 1. Main Application
- **MyApp**: Application entry point

### 2. Authentication Layer
- **LoginPage**: User login component
- **RegisterPage**: User registration component
- **ForgetPassword**: Password recovery component

### 3. Service Layer
- **DatabaseProduct**: Product management service
  - Product CRUD operations
  - Image upload functionality
  - Analytics tracking
- **DatabaseOrder**: Order management service
  - Order creation and processing
  - Order status management

### 4. User Interface Components

#### User Panel
- **UserPage**: Main user interface
- **ProductsPage**: Product browsing
- **ProductDetailPage**: Product details view
- **BuyNowPage**: Checkout page
- **UserOrderPage**: User order history

#### Admin Panel
- **AdminHome**: Admin dashboard
- **AdminManageProducts**: Product management interface
- **AddProducts**: Add product form
- **ViewOrderPage**: Order management

### 5. Utilities
- **FuzzySearch**: Search algorithm component

### 6. External Components (Firebase)
- **FirebaseAuth**: Authentication service
- **FirebaseFirestore**: Database service
- **FirebaseStorage**: File storage service

### 7. Framework
- **Flutter SDK**: UI framework and state management

## Component Relationships

### Application Flow
- MyApp → LoginPage/RegisterPage
- LoginPage → AdminHome (admin role)
- LoginPage → UserPage (user role)

### User Panel Dependencies
- UserPage contains ProductsPage
- ProductsPage → ProductDetailPage
- ProductDetailPage → BuyNowPage
- All use ProductService and OrderService

### Admin Panel Dependencies
- AdminHome → ManageProducts
- AdminHome → ViewOrderPage
- Uses ProductService and OrderService

### Service Dependencies
- ProductService → Firestore, Storage
- OrderService → Firestore
- All services use Firebase APIs

### Authentication Dependencies
- LoginPage/RegisterPage → FirebaseAuth, Firestore

## How to View

### Online (Easiest)
1. Go to http://www.plantuml.com/plantuml/uml/
2. Open `Mobile_Store_UML_Component_Diagram.puml`
3. Copy all content and paste
4. Diagram renders automatically

### VS Code
1. Install "PlantUML" extension
2. Open the `.puml` file
3. Press `Alt+D` (Windows) or `Cmd+D` (Mac)

## Component Diagram Elements

- **Component**: Rectangular box with <<component>> stereotype
- **Interface**: Small circle (lollipop) or rectangle
- **Dependency**: Dashed arrow (uses)
- **Package**: Grouped components
- **Note**: Additional information

## Key Features Shown

✅ **System Architecture** - Physical structure  
✅ **Component Interfaces** - Provided services  
✅ **Dependencies** - Component relationships  
✅ **External Services** - Firebase integration  
✅ **Layer Separation** - UI, Service, External layers  
✅ **Modularity** - Component organization  

## Use Cases

- Understanding system architecture
- Component design
- Dependency management
- Integration planning
- System documentation
- Team communication
- Refactoring guidance

## Architecture Layers

1. **Presentation Layer**: UI components (User/Admin panels)
2. **Service Layer**: Business logic (ProductService, OrderService)
3. **External Layer**: Firebase services (Auth, Firestore, Storage)
4. **Framework Layer**: Flutter SDK

## Component Dependencies Summary

| Component | Depends On |
|-----------|------------|
| LoginPage | FirebaseAuth, Firestore, Flutter |
| UserPage | ProductsPage, Flutter |
| ProductsPage | ProductService, Flutter |
| ProductDetailPage | ProductService, FuzzySearch, Flutter |
| BuyNowPage | OrderService, Flutter |
| ProductService | Firestore, Storage |
| OrderService | Firestore |
| AddProducts | ProductService, Flutter |

## Design Patterns Shown

1. **Service Layer Pattern**: Business logic separated from UI
2. **Dependency Injection**: Components depend on services
3. **Layered Architecture**: Clear separation of concerns
4. **External Service Integration**: Firebase services as external components
