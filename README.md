# 📚 Library Management System

A comprehensive web-based Library Management System built with JSP, Java, and Oracle Database. This system manages both new and old book inventories, facilitates online book transactions, and provides administrative controls for complete library operations.

![Project Type](https://img.shields.io/badge/Type-Library%20Management-blue)
![Technology](https://img.shields.io/badge/Technology-JSP-orange)
![Database](https://img.shields.io/badge/Database-Oracle-red)
![Status](https://img.shields.io/badge/Status-Active-green)

## 🌟 Features

### For Users
- 📖 Browse new and old books
- 🔍 Advanced search functionality (by subject, author, publication)
- 🛒 Purchase new books online
- 💰 Buy second-hand books at discounted prices
- 📤 Sell old books to the system

### For Administrators
- ➕ Add new books to inventory
- ✏️ Edit/Delete book records
- 📊 View order lists (new & old books)
- 📈 Stock register management
- 🔐 Secure password management
- 📋 Generate reports

## 🛠️ Technology Stack

- **Frontend**: JSP, HTML, CSS
- **Backend**: Java, JSP
- **Database**: Oracle Database 11g XE
- **JDBC Driver**: Oracle JDBC Thin Driver
- **Server**: Apache Tomcat (or any JSP-compatible server)

## 📋 Prerequisites

- JDK 1.7 or higher
- Apache Tomcat 7.0 or higher
- Oracle Database 11g XE or higher
- Oracle JDBC Driver (ojdbc jar)

## 🚀 Installation & Setup

### 1. Database Setup

```sql
-- Create tables in Oracle Database

-- New Books Table
CREATE TABLE new_book (
    book_no VARCHAR2(20) PRIMARY KEY,
    subject VARCHAR2(100),
    author VARCHAR2(100),
    publication VARCHAR2(100),
    price NUMBER(10,2),
    quantity NUMBER
);

-- Old Books Table
CREATE TABLE old_book (
    book_no VARCHAR2(20) PRIMARY KEY,
    subject VARCHAR2(100),
    author VARCHAR2(100),
    publication VARCHAR2(100),
    price NUMBER(10,2),
    quantity NUMBER
);

-- Purchase New Book Orders
CREATE TABLE purchase_new_book (
    order_no NUMBER PRIMARY KEY,
    order_date VARCHAR2(20),
    subject VARCHAR2(100),
    author VARCHAR2(100),
    publication VARCHAR2(100),
    quantity NUMBER,
    price NUMBER(10,2),
    amount NUMBER(10,2),
    name VARCHAR2(100),
    contact VARCHAR2(20),
    address VARCHAR2(200)
);

-- Purchase Old Book Orders
CREATE TABLE purchase_old_book (
    order_no NUMBER PRIMARY KEY,
    order_date VARCHAR2(20),
    subject VARCHAR2(100),
    author VARCHAR2(100),
    publication VARCHAR2(100),
    quantity NUMBER,
    price NUMBER(10,2),
    amount NUMBER(10,2),
    name VARCHAR2(100),
    contact VARCHAR2(20),
    address VARCHAR2(200)
);

-- Sale Old Book Records
CREATE TABLE sale_old_book (
    order_no NUMBER PRIMARY KEY,
    order_date VARCHAR2(20),
    subject VARCHAR2(100),
    author VARCHAR2(100),
    publication VARCHAR2(100),
    quantity NUMBER,
    name VARCHAR2(100),
    contact VARCHAR2(20),
    address VARCHAR2(200)
);
```

### 2. Database Configuration

Update the database connection details in JSP files:
```java
Connection con = DriverManager.getConnection(
    "jdbc:oracle:thin:@localhost:1521:xe",
    "system",
    "your_password"
);
```

### 3. Deploy Application

1. Copy the project folder to Tomcat's `webapps` directory
2. Start Tomcat server
3. Access the application at: `http://localhost:8080/project/home.jsp`

## 📁 Project Structure

```
project/
├── home.jsp                    # Main landing page
├── main.jsp                    # Default content page
├── admin.jsp                   # Admin login
├── admin_panel.jsp             # Admin dashboard
├── add_new_book.jsp           # Add new books
├── add_old_book.jsp           # Add old books
├── delete_new_book.jsp        # Edit/Delete new books
├── delete_old_book.jsp        # Edit/Delete old books
├── purchase_new_book.jsp      # Buy new books
├── purchase_old_book.jsp      # Buy old books
├── sale_old_book.jsp          # Sell old books
├── search_book.jsp            # Search interface
├── seach_new_book.jsp         # Search new books
├── search_old_book.jsp        # Search old books
├── list_old_book_order.jsp    # Old book orders list
├── list_of_sale_order.jsp     # Sale orders list
├── stock_new_book.jsp         # New book stock register
├── stock_old_book.jsp         # Old book stock register
├── change_pass.jsp            # Change password
├── old_book_option.jsp        # Old book operations menu
├── images/                    # Image resources
│   └── bgimg.avif
├── README.md
├── SYNOPSIS.md
└── FUNCTIONALITY_DOCUMENTATION.md
```

## 💻 Usage

### For Customers

1. **Browse Books**: Navigate to the home page
2. **Search**: Click "SEARCHING" to find books by subject, author, or publication
3. **Buy New Books**: Click "BUY NEW BOOK" and fill in the order form
4. **Buy Old Books**: Select "BUY/SALE OLD BOOK" → "Buy Old Book"
5. **Sell Books**: Select "BUY/SALE OLD BOOK" → "Sell Old Book"

### For Administrators

1. **Login**: Click "ADMINISTRATION" and enter credentials
2. **Add Books**: Use "ADD NEW BOOK" or "ADD OLD BOOK" from admin panel
3. **Manage Inventory**: Edit or delete books using respective options
4. **View Orders**: Access order lists for tracking
5. **Check Stock**: View stock registers for inventory management

## 🔐 Security Notes

**Current Implementation**: Basic security with admin password protection

**Recommendations for Production**:
- Implement prepared statements to prevent SQL injection
- Use password hashing (BCrypt, SHA-256)
- Add session management
- Implement CSRF protection
- Use HTTPS for secure communication
- Input sanitization and validation

## 📊 Database Schema

### Tables
- `new_book`: New book inventory
- `old_book`: Old/used book inventory
- `purchase_new_book`: New book orders
- `purchase_old_book`: Old book orders
- `sale_old_book`: Books sold to the system

## 🎯 Future Enhancements

- [ ] User registration and authentication
- [ ] Shopping cart functionality
- [ ] Payment gateway integration
- [ ] Email notifications
- [ ] Mobile responsive design
- [ ] Book cover image upload
- [ ] Rating and review system
- [ ] Advanced analytics dashboard
- [ ] Export reports (PDF, Excel)
- [ ] REST API development

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 Documentation

- [Synopsis](SYNOPSIS.md) - Project overview and objectives
- [Functionality Documentation](FUNCTIONALITY_DOCUMENTATION.md) - Complete feature details

## 📧 Contact

Project Link: [https://github.com/yourusername/library-management-system](https://github.com/yourusername/library-management-system)

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 🙏 Acknowledgments

- Oracle Database for robust data management
- Apache Tomcat for reliable web server
- JSP technology for dynamic web pages

---

**Note**: This is an academic/educational project. For production use, implement proper security measures and follow best practices.

**Version**: 1.0  
**Last Updated**: November 2025
