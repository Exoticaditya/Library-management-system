# LIBRARY MANAGEMENT SYSTEM - COMPLETE FUNCTIONALITY DOCUMENTATION

## Table of Contents
1. [Introduction](#introduction)
2. [System Features](#system-features)
3. [Module-wise Functionality](#module-wise-functionality)
4. [Page-wise Detailed Functionality](#page-wise-detailed-functionality)
5. [Database Operations](#database-operations)
6. [User Workflows](#user-workflows)
7. [Technical Specifications](#technical-specifications)

---

## Introduction

The Library Management System is a comprehensive web-based application built using JSP (JavaServer Pages) technology. It manages both new and old book inventories, facilitates online book transactions, and provides administrative controls for complete library operations.

---

## System Features

### Core Features
1. **Book Inventory Management**
   - Add new books to inventory
   - Add old/used books to inventory
   - Update book information
   - Delete books from inventory
   - Track stock levels

2. **Order Processing**
   - Purchase new books
   - Purchase old books
   - Sell old books to the system
   - Automatic order number generation
   - Date-stamped transactions

3. **Search & Browse**
   - Search new books by various criteria
   - Search old books by various criteria
   - Browse book catalog
   - View book details

4. **Administrative Controls**
   - Secure admin panel access
   - Password management
   - Order list viewing
   - Stock register maintenance
   - Report generation

5. **User Interface**
   - Responsive navigation
   - Interactive forms
   - Visual feedback on actions
   - Intuitive design

---

## Module-wise Functionality

### 1. User Module

#### A. Book Browsing
- **Purpose**: Allow users to view available books
- **Features**:
  - Display book catalog
  - Show book details (subject, author, publication, price)
  - Stock availability information

#### B. Book Purchasing
- **New Book Purchase**:
  - Search available new books
  - Select books by subject, author, publication
  - Enter customer details (name, contact, address)
  - Specify quantity
  - Automatic price calculation
  - Generate order confirmation

- **Old Book Purchase**:
  - Browse second-hand books
  - Check discounted prices
  - Place orders with customer information
  - Automatic stock update after purchase

#### C. Book Selling
- **Old Book Sale**:
  - Submit old books for sale
  - Enter book details
  - Specify quantity and condition
  - Add to old book inventory
  - Generate sale receipt

#### D. Search Functionality
- **Search Criteria**:
  - By subject/category
  - By author name
  - By publication
  - Combined search options
- **Search Types**:
  - New book search
  - Old book search
  - Unified search interface

### 2. Administrator Module

#### A. Book Management

**Add New Book**
- **Page**: `add_new_book.jsp`
- **Functionality**:
  - Enter book number (unique identifier)
  - Input subject/category
  - Specify author name
  - Add publication details
  - Set price
  - Define quantity
  - Save to database
  - Form validation
  - Reset option
- **Database Operation**: INSERT into `new_book` table

**Add Old Book**
- **Page**: `add_old_book.jsp`
- **Functionality**:
  - Similar to new book addition
  - Includes book condition assessment
  - Discounted pricing
  - Save to old_book inventory
- **Database Operation**: INSERT into `old_book` table

**Delete/Edit New Book**
- **Page**: `delete_new_book.jsp`
- **Functionality**:
  - List all new books
  - Select book to edit or delete
  - Update book information
  - Remove books from inventory
  - Confirm deletions
- **Database Operations**: UPDATE and DELETE on `new_book` table

**Delete/Edit Old Book**
- **Page**: `delete_old_book.jsp`
- **Functionality**:
  - List all old books
  - Modify book details
  - Remove old books
  - Manage stock levels
- **Database Operations**: UPDATE and DELETE on `old_book` table

#### B. Order Management

**List of New Book Orders**
- **Page**: `list_new_book_order.jsp`
- **Functionality**:
  - Display all new book orders
  - Show order details (order number, date, customer info)
  - View order status
  - Track quantities and prices
  - Generate order reports
- **Database Operation**: SELECT from `purchase_new_book` table

**List of Old Book Orders**
- **Page**: `list_old_book_order.jsp`
- **Functionality**:
  - Display old book purchase orders
  - Customer information
  - Order tracking
  - Transaction history
- **Database Operation**: SELECT from `purchase_old_book` table

**List of Sale Orders**
- **Page**: `list_of_sale_order.jsp`
- **Functionality**:
  - View books sold to the system
  - Seller information
  - Sale transaction details
  - Date-wise records
- **Database Operation**: SELECT from `sale_old_book` table

#### C. Stock Management

**Stock Register - New Books**
- **Page**: `stock_new_book.jsp`
- **Functionality**:
  - Display complete new book inventory
  - Show current stock levels
  - Book-wise details
  - Stock valuation
  - Low stock alerts
- **Database Operation**: SELECT from `new_book` table

**Stock Register - Old Books**
- **Page**: `stock_old_book.jsp`
- **Functionality**:
  - Display old book inventory
  - Available quantities
  - Book condition information
  - Stock management
- **Database Operation**: SELECT from `old_book` table

#### D. Security Features

**Admin Login**
- **Page**: `admin.jsp`
- **Functionality**:
  - Secure authentication
  - Username and password verification
  - Access control to admin panel
  - Session management
- **Security**: Password protection for admin operations

**Change Password**
- **Page**: `change_pass.jsp`
- **Functionality**:
  - Update admin password
  - Old password verification
  - New password confirmation
  - Secure password storage
- **Database Operation**: UPDATE admin credentials

**Admin Panel**
- **Page**: `admin_panel.jsp`
- **Functionality**:
  - Central dashboard for administrators
  - Quick access to all admin functions
  - Navigation menu with all features
  - Organized interface with sections:
    - Book management
    - Order management
    - Stock registers
    - System administration

---

## Page-wise Detailed Functionality

### 1. `home.jsp` - Main Landing Page
**Purpose**: Entry point of the application

**Features**:
- Navigation menu with buttons:
  - HOME: Return to main page
  - BUY/SALE OLD BOOK: Access old book transactions
  - BUY NEW BOOK: Purchase new books
  - ADMINISTRATION: Admin panel access
  - SEARCHING: Search functionality
  - CONTACT US: Contact information
- Logo display
- Embedded iframe for content display
- Copyright information
- Responsive layout

**Technical Details**:
- Uses iframe named "frm" for dynamic content loading
- CSS styling for buttons with hover effects
- Color scheme: #333A56, #535F80, #E7E9F0

### 2. `main.jsp` - Default Content Page
**Purpose**: Default display page when no content is selected

**Features**:
- Welcome image display
- Initial landing content
- Placeholder for iframe content

### 3. `purchase_new_book.jsp` - New Book Purchase
**Purpose**: Process new book orders from customers

**Features**:
- **Auto-generated Order Number**:
  - Queries database for last order number
  - Increments automatically
  - Ensures unique order IDs

- **Order Date**: Auto-filled with current date

- **Book Selection**:
  - Subject field
  - Author field
  - Publication field

- **Order Details**:
  - Quantity specification
  - Automatic stock validation
  - Price calculation from inventory
  - Total amount computation

- **Customer Information**:
  - Name
  - Contact number
  - Delivery address

- **Processing**:
  - Validates book availability in stock
  - Checks sufficient quantity
  - Calculates total amount (price × quantity)
  - Deducts quantity from stock
  - Saves order to database
  - Displays confirmation message

**Database Tables Used**:
- `new_book`: Check availability and price
- `purchase_new_book`: Save order details

**Validation**:
- Book must exist in inventory
- Sufficient stock must be available
- All fields are required

### 4. `purchase_old_book.jsp` - Old Book Purchase
**Purpose**: Enable customers to buy second-hand books

**Features**:
- Similar structure to new book purchase
- Works with old_book inventory
- Discounted pricing
- Stock management for used books

**Database Tables Used**:
- `old_book`: Check availability
- `purchase_old_book`: Save order

### 5. `sale_old_book.jsp` - Sell Old Books
**Purpose**: Accept old books from customers

**Features**:
- **Order Generation**: Auto-incremented order number
- **Book Information Collection**:
  - Subject
  - Author
  - Publication
  - Quantity
  
- **Seller Information**:
  - Name
  - Contact details
  - Address

- **Processing**:
  - Checks if book already exists in old_book table
  - If exists: Updates quantity
  - If new: Adds to inventory with provided details
  - Records sale transaction
  - Generates confirmation

**Database Operations**:
- INSERT into `sale_old_book` table
- UPDATE or INSERT into `old_book` table (based on existence)

### 6. `add_new_book.jsp` - Add New Book (Admin)
**Purpose**: Administrative function to add books to inventory

**Features**:
- **Input Fields**:
  - Book Number (unique identifier)
  - Subject/Category
  - Author name
  - Publication
  - Price
  - Initial quantity

- **Form Controls**:
  - SAVE button: Submit data
  - RESET button: Clear form

- **Validation**:
  - All fields required
  - Duplicate book number check
  - Data format validation

**Database Operation**:
```sql
INSERT INTO new_book VALUES (book_no, subject, author, publication, price, quantity)
```

### 7. `add_old_book.jsp` - Add Old Book (Admin)
**Purpose**: Add second-hand books to inventory

**Features**:
- Similar to add_new_book.jsp
- Adapted for old book pricing
- Condition assessment (if applicable)

### 8. `delete_new_book.jsp` - Delete/Edit New Book (Admin)
**Purpose**: Modify or remove new books from inventory

**Features**:
- **Display Section**:
  - Lists all new books in table format
  - Shows all book details
  - Organized by book number

- **Edit Functionality**:
  - Select book to edit
  - Modify any field (subject, author, publication, price, quantity)
  - Update database
  - Confirmation message

- **Delete Functionality**:
  - Select book to delete
  - Confirmation prompt
  - Remove from database
  - Success notification

**Database Operations**:
- SELECT: Display all books
- UPDATE: Modify book details
- DELETE: Remove book from inventory

### 9. `delete_old_book.jsp` - Delete/Edit Old Book (Admin)
**Purpose**: Manage old book inventory

**Features**:
- Similar to delete_new_book.jsp
- Operations on old_book table
- Edit and delete capabilities

### 10. `search_book.jsp` - Search Interface
**Purpose**: Main search page with options

**Features**:
- **Navigation Buttons**:
  - OLD BOOK: Search in old book inventory
  - NEW BOOK: Search in new book inventory

- **Display Area**: iframe for search results

- **Layout**:
  - Header with title
  - Button navigation
  - Results display area

### 11. `seach_new_book.jsp` - Search New Books
**Purpose**: Search functionality for new books

**Features**:
- **Search Criteria**:
  - By subject
  - By author
  - By publication
  - Combined search

- **Search Processing**:
  - Input search terms
  - Query database with LIKE operator
  - Display matching results in table
  - Show all relevant details (book_no, subject, author, publication, price, quantity)

**Database Operation**:
```sql
SELECT * FROM new_book WHERE subject LIKE '%search_term%' 
OR author LIKE '%search_term%' 
OR publication LIKE '%search_term%'
```

### 12. `search_old_book.jsp` - Search Old Books
**Purpose**: Search second-hand book inventory

**Features**:
- Similar search interface for old books
- Query old_book table
- Display available old books

### 13. `list_old_book_order.jsp` - Old Book Orders List (Admin)
**Purpose**: Display all old book purchase orders

**Features**:
- **Information Displayed**:
  - Order number
  - Order date
  - Book details (subject, author, publication)
  - Quantity
  - Price and amount
  - Customer information (name, contact, address)

- **Table Format**: Organized view of all orders

- **Sorting**: Typically by order number or date

**Database Query**:
```sql
SELECT * FROM purchase_old_book ORDER BY order_no DESC
```

### 14. `list_new_book_order.jsp` - New Book Orders List (Admin)
**Purpose**: View all new book orders

**Features**:
- Complete order history
- Customer details
- Order tracking information
- Financial summary

### 15. `list_of_sale_order.jsp` - Sale Orders List (Admin)
**Purpose**: Track books sold to the system

**Features**:
- Sale transaction records
- Seller information
- Books acquired through sales
- Inventory addition tracking

### 16. `stock_new_book.jsp` - New Book Stock Register (Admin)
**Purpose**: Inventory management for new books

**Features**:
- **Stock Information**:
  - Book number
  - Subject
  - Author
  - Publication
  - Price
  - Current quantity
  - Total value (price × quantity)

- **Reports**:
  - Complete stock list
  - Total inventory value
  - Stock levels
  - Reorder indicators

**Database Query**:
```sql
SELECT * FROM new_book
```

### 17. `stock_old_book.jsp` - Old Book Stock Register (Admin)
**Purpose**: Manage old book inventory

**Features**:
- Similar to new book stock register
- Old book specific details
- Condition information (if tracked)

### 18. `admin.jsp` - Admin Login
**Purpose**: Authentication gateway for administrators

**Features**:
- **Login Form**:
  - Username field
  - Password field
  - Login button

- **Authentication**:
  - Verify credentials against database
  - Session creation on success
  - Redirect to admin panel
  - Error message on failure

- **Security**:
  - Password encryption (if implemented)
  - Session management
  - Prevent unauthorized access

### 19. `admin_panel.jsp` - Admin Dashboard
**Purpose**: Central control panel for administrators

**Features**:
- **Left Navigation Panel** (30% width):
  - Administrator Authorities section
  - Admin image/icon
  - Links to all admin functions:
    - ADD NEW BOOK
    - ADD OLD BOOK
    - DELETE/EDIT OLD BOOK
    - DELETE/EDIT NEW BOOK
    - LIST OF OLD BOOK ORDERS
    - LIST OF NEW BOOK ORDERS
    - STOCK REGISTER OF OLD BOOK
    - STOCK REGISTER OF NEW BOOK
    - CHANGE PASSWORD
    - LOG OUT

- **Main Content Area** (70% width):
  - iframe named "adminfrm"
  - Displays selected admin function
  - Dynamic content loading

- **Header**:
  - Title: ADMINISTRATOR PANEL
  - Styling with orange color

**Layout**:
- Frameset design
- Fixed left navigation
- Dynamic right content
- Color scheme: lightblue navigation, white content

### 20. `change_pass.jsp` - Change Password (Admin)
**Purpose**: Update administrator password

**Features**:
- **Input Fields**:
  - Current password
  - New password
  - Confirm new password

- **Validation**:
  - Verify current password
  - Match new password with confirmation
  - Password strength requirements (if any)

- **Processing**:
  - Authenticate current password
  - Update with new password
  - Success/failure message
  - Re-login requirement

### 21. `old_book_option.jsp` - Old Book Operations Menu
**Purpose**: Navigation for old book transactions

**Features**:
- **Options**:
  - Purchase old books
  - Sell old books to system

- **Navigation**: Links to respective pages

### 22. `show.jsp` - Display Page
**Purpose**: Show specific information or results

**Features**:
- Dynamic content display
- Result presentation
- May be used for confirmations or detailed views

### 23. `test.jsp` - Testing Page
**Purpose**: Development and testing

**Features**:
- Test database connections
- Debug code
- Development utilities

### 24. `search_image.jsp` - Search Page Image
**Purpose**: Default image for search interface

**Features**:
- Welcome image
- Placeholder content

---

## Database Operations

### Tables Structure

#### 1. `new_book` Table
**Columns**:
- `book_no`: VARCHAR/NUMBER - Unique book identifier
- `subject`: VARCHAR - Book category/subject
- `author`: VARCHAR - Author name
- `publication`: VARCHAR - Publisher name
- `price`: NUMBER - Book price
- `quantity`: NUMBER - Stock quantity

**Primary Key**: book_no

#### 2. `old_book` Table
**Columns**:
- `book_no`: VARCHAR/NUMBER - Unique identifier
- `subject`: VARCHAR - Book category
- `author`: VARCHAR - Author name
- `publication`: VARCHAR - Publisher
- `price`: NUMBER - Discounted price
- `quantity`: NUMBER - Available quantity

**Primary Key**: book_no

#### 3. `purchase_new_book` Table
**Columns**:
- `order_no`: NUMBER - Unique order ID
- `order_date`: VARCHAR/DATE - Purchase date
- `subject`: VARCHAR - Book subject
- `author`: VARCHAR - Book author
- `publication`: VARCHAR - Book publication
- `quantity`: NUMBER - Ordered quantity
- `price`: NUMBER - Unit price
- `amount`: NUMBER - Total amount (price × quantity)
- `name`: VARCHAR - Customer name
- `contact`: VARCHAR - Contact number
- `address`: VARCHAR - Delivery address

**Primary Key**: order_no

#### 4. `purchase_old_book` Table
**Columns**: Similar to purchase_new_book
**Purpose**: Track old book purchases

#### 5. `sale_old_book` Table
**Columns**:
- `order_no`: NUMBER - Sale order ID
- `order_date`: VARCHAR/DATE - Sale date
- `subject`: VARCHAR - Book subject
- `author`: VARCHAR - Book author
- `publication`: VARCHAR - Publisher
- `quantity`: NUMBER - Sold quantity
- `name`: VARCHAR - Seller name
- `contact`: VARCHAR - Contact number
- `address`: VARCHAR - Seller address

**Primary Key**: order_no

### Key Database Operations

#### INSERT Operations
- Add new books to inventory
- Record purchase orders
- Save sale transactions
- Add customer information

#### SELECT Operations
- Retrieve book details
- Search books by criteria
- List orders
- Generate stock reports
- Fetch last order number

#### UPDATE Operations
- Modify book information
- Update stock quantities after purchase/sale
- Change passwords
- Edit order details (if allowed)

#### DELETE Operations
- Remove books from inventory
- Delete obsolete records
- Clean up test data

### Transaction Management
- **Stock Updates**: Automatic quantity adjustment after purchase
- **Order Processing**: Sequential order number generation
- **Data Integrity**: Validation before database commits
- **Rollback**: Error handling for failed transactions (should be implemented)

---

## User Workflows

### Workflow 1: Customer Purchasing New Book
1. Navigate to home page
2. Click "BUY NEW BOOK"
3. Form displays with auto-generated order number
4. Enter book details (subject, author, publication)
5. Enter quantity desired
6. Provide customer information (name, contact, address)
7. Click SUBMIT
8. System validates:
   - Book exists in inventory
   - Sufficient stock available
9. System calculates total amount
10. Stock quantity is reduced
11. Order is saved to database
12. Confirmation message displayed

### Workflow 2: Customer Selling Old Book
1. From home page, click "BUY/SALE OLD BOOK"
2. Select "SELL OLD BOOK" option
3. Form displays with auto-generated order number
4. Enter book details (subject, author, publication, quantity)
5. Provide seller information
6. Click SUBMIT
7. System checks if book exists in old_book inventory:
   - If yes: Adds quantity to existing record
   - If no: Creates new record
8. Sale order is recorded
9. Confirmation displayed

### Workflow 3: Admin Adding New Book
1. Login to admin panel
2. From navigation, click "ADD NEW BOOK"
3. Enter book details:
   - Unique book number
   - Subject
   - Author
   - Publication
   - Price
   - Initial quantity
4. Click SAVE
5. System validates:
   - Book number is unique
   - All required fields filled
6. Book added to new_book table
7. Success message shown
8. Form resets for next entry

### Workflow 4: Admin Viewing Orders
1. Login to admin panel
2. Click "LIST OF NEW BOOK ORDERS" or "LIST OF OLD BOOK ORDERS"
3. System queries database
4. Orders displayed in table format showing:
   - Order number
   - Date
   - Book details
   - Customer information
   - Amount
5. Admin can review all pending/completed orders

### Workflow 5: Searching for Books
1. From home page, click "SEARCHING"
2. Choose between OLD BOOK or NEW BOOK
3. Enter search criteria (subject, author, or publication)
4. Click Search
5. System queries database using LIKE operator
6. Matching results displayed with:
   - Book number
   - Subject
   - Author
   - Publication
   - Price
   - Available quantity
7. User can view details and proceed to purchase

---

## Technical Specifications

### Front-end Technologies
- **JSP (JavaServer Pages)**: Dynamic page generation
- **HTML**: Page structure
- **CSS**: Styling and layout
  - Inline styles
  - Internal style sheets
  - Hover effects
  - Responsive layouts

### Back-end Technologies
- **Java**: Server-side logic
- **JSP Scriptlets**: Embedded Java code
- **JDBC**: Database connectivity

### Database Connectivity
- **Driver**: oracle.jdbc.driver.OracleDriver
- **Connection String**: `jdbc:oracle:thin:@localhost:1521:xe`
- **Database**: Oracle Database XE
- **Schema**: system
- **Password**: prerna (configurable)

### Java Libraries Used
- `java.sql.*`: Database operations
- `java.util.*`: Utility classes (Calendar for date)

### Page Navigation
- **Hyperlinks**: Simple navigation between pages
- **iframes**: Embedded content display
- **Form submission**: POST method (implicit)
- **Target frames**: Named frames for content loading

### Form Handling
- **Method**: GET (URL parameters)
- **Validation**: HTML5 required attribute
- **Processing**: JSP scriptlets
- **Feedback**: Inline messages

### Security Features (Current Implementation)
- Admin password protection
- Direct SQL queries (Note: Vulnerable to SQL injection)

### Security Recommendations
- Implement prepared statements to prevent SQL injection
- Use session management for authentication
- Encrypt passwords (currently plain text)
- Add CSRF protection
- Input sanitization
- Use HTTPS for data transmission

### UI/UX Features
- **Hover Effects**: Buttons change color and size
- **Color Scheme**: Consistent across pages
- **Table Layouts**: Organized data presentation
- **Form Validation**: Required field indicators
- **Responsive Elements**: Flexible sizing

### Code Structure
- **Separation of Concerns**: Presentation and logic mixed (JSP Model 1)
- **Reusability**: Similar patterns across pages
- **Database Connection**: Repeated in each page (should be centralized)

### Performance Considerations
- Database connections opened and closed per request
- No connection pooling (recommended for production)
- Direct queries without optimization
- No caching mechanism

### Deployment Requirements
- **Web Server**: Apache Tomcat 7.0+ or compatible
- **JDK**: Java Development Kit 1.7+
- **Database**: Oracle Database 11g XE or higher
- **JDBC Driver**: Oracle JDBC thin driver (ojdbc jar)

### Configuration Files (Recommended)
- `web.xml`: Web application deployment descriptor
- `context.xml`: Database connection pooling
- `config.properties`: Application settings

---

## System Advantages

1. **User-Friendly Interface**: Easy navigation and intuitive design
2. **Automated Operations**: Auto-generated order numbers and date stamps
3. **Real-Time Stock Management**: Immediate inventory updates
4. **Dual Inventory**: Handles both new and old books separately
5. **Comprehensive Search**: Multiple search criteria available
6. **Administrative Control**: Complete management capabilities
7. **Order Tracking**: Unique order numbers for tracking
8. **Customer Information**: Maintains customer details for records
9. **Stock Reports**: Easy stock register viewing
10. **Flexible Operations**: Buy, sell, add, edit, delete functionality

## System Limitations (Current Version)

1. **Security**: SQL injection vulnerability, plain text passwords
2. **No User Registration**: No customer account system
3. **Payment Integration**: No online payment gateway
4. **No Shopping Cart**: Cannot order multiple books at once
5. **Limited Reporting**: Basic stock and order lists only
6. **No Email Notifications**: Manual order confirmation
7. **Session Management**: Basic or no session handling
8. **Mobile Responsiveness**: Not optimized for mobile devices
9. **No Image Support**: No book cover images
10. **Centralized DB Connection**: Database credentials in every file

## Recommended Enhancements

### Short-term
1. Implement prepared statements for SQL injection prevention
2. Add password encryption (BCrypt or similar)
3. Create central database connection utility class
4. Add session management for user login
5. Implement proper error handling and logging

### Medium-term
1. User registration and login system
2. Shopping cart functionality
3. Email notification system
4. Book cover image upload and display
5. Advanced search filters
6. Pagination for large result sets
7. Export reports to PDF/Excel

### Long-term
1. Payment gateway integration
2. Mobile responsive design
3. RESTful API development
4. Recommendation system
5. Rating and review system
6. Multi-language support
7. Analytics dashboard
8. Real-time notifications
9. Inventory forecasting
10. Integration with external book APIs

---

## Conclusion

The Library Management System is a comprehensive web application that successfully manages book inventory and facilitates online transactions. With its dual functionality for new and old books, administrative controls, and search capabilities, it provides a solid foundation for library and bookstore management.

The system demonstrates practical implementation of JSP, JDBC, and Oracle Database integration. While it has some security and architectural limitations typical of academic projects, it showcases core functionality required for library management.

With the recommended enhancements, this system can be evolved into a production-ready application suitable for commercial deployment.

---

**Document Version**: 1.0  
**Last Updated**: November 2025  
**Project Type**: Library Management System  
**Technology**: JSP, Java, Oracle Database
