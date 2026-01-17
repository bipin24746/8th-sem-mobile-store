# Mobile Store System - UML Class Diagram

## File
**`Mobile_Store_UML_Class_Diagram.puml`** - Complete all-in-one UML class diagram

## Quick View

### Option 1: Online (Easiest)
1. Go to http://www.plantuml.com/plantuml/uml/
2. Open `Mobile_Store_UML_Class_Diagram.puml`
3. Copy all content and paste into the online editor
4. Diagram renders automatically

### Option 2: VS Code
1. Install "PlantUML" extension
2. Open `Mobile_Store_UML_Class_Diagram.puml`
3. Press `Alt+D` (Windows) or `Cmd+D` (Mac) to preview

### Option 3: IntelliJ IDEA / Android Studio
1. Install PlantUML plugin
2. Open the `.puml` file
3. Diagram renders automatically

## Diagram Contents

✅ **Core Application** - MyApp entry point  
✅ **Authentication** - Login, Register, Password Recovery  
✅ **Services** - DatabaseProduct, DatabaseOrder  
✅ **Admin Panel** - All admin management screens  
✅ **User Panel** - All user-facing screens  
✅ **UI Components** - Reusable UI widgets  
✅ **Utilities** - FuzzySearch algorithm  
✅ **External Dependencies** - Firebase & Flutter  
✅ **All Relationships** - Complete navigation flow  

## System Architecture

```
MyApp → Loginpage → (AdminHome | UserPage)
                    ↓
        Admin Panel          User Panel
        - Manage Products    - Browse Products
        - View Orders        - Search Products
        - User Info          - Product Details
        - Settings           - Place Orders
                             - View Orders
```

## Key Features Shown

- **Role-based access control** (Admin vs User)
- **Product management** (CRUD operations)
- **Order processing** system
- **Search functionality** with fuzzy matching
- **Product recommendations** based on category/brand/tags
- **Image upload** to Firebase Storage
- **View and order tracking** for products
