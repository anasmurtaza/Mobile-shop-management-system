# 📱 Mobile Shop Management System (SQL Database)

A relational database project designed to manage the daily operations of
a mobile phone shop using SQL. The system stores and manages information
related to customers, mobile phones, suppliers, employees, purchases,
stock, and payment bills.

------------------------------------------------------------------------

# 📌 Project Overview

The Mobile Shop Management System is a database management project that
helps organize and maintain records of a mobile shop. It is designed
using SQL and demonstrates relational database concepts such as primary
keys, foreign keys, relationships, and CRUD operations.

This project can be used as a learning resource for Database Management
Systems (DBMS) and SQL.

------------------------------------------------------------------------

# ✨ Features

-   Customer Management
-   Mobile Inventory Management
-   Supplier Management
-   Employee Management
-   Purchase Records
-   Stock Management
-   Payment Bill Management
-   Relational Database Design
-   SQL Queries for Data Management

------------------------------------------------------------------------

# 🗂 Database Tables

The project contains the following tables:

1.  Customer
2.  Mobile
3.  Supplier
4.  Employee
5.  Purchase
6.  Stock
7.  PaymentBill

------------------------------------------------------------------------

# 🛠 Technologies Used

-   SQL
-   Oracle SQL / SQL Developer
-   Relational Database Management System (RDBMS)
-   Entity Relationship Diagram (ERD)

------------------------------------------------------------------------

# 🗃 Database Schema

## Customer

Stores customer information.

-   Customer ID
-   Name
-   Gender
-   Email
-   Contact Number
-   Address

------------------------------------------------------------------------

## Mobile

Stores mobile phone details.

-   IMEI Number
-   Company Name
-   Series
-   Model
-   RAM
-   ROM
-   Display Size
-   Display Quality
-   Processor
-   Battery Capacity
-   Color
-   Price

------------------------------------------------------------------------

## Supplier

Stores supplier details.

-   Supplier ID
-   Name
-   Email
-   Contact Number
-   Address
-   Supply Date

------------------------------------------------------------------------

## Employee

Stores employee records.

-   Employee ID
-   Name
-   Gender
-   Email
-   Contact Number
-   Address
-   Salary

------------------------------------------------------------------------

## Purchase

Stores purchase information.

-   Customer ID
-   Mobile IMEI Number
-   Purchase Date
-   Paid Amount

------------------------------------------------------------------------

## Stock

Maintains inventory records.

-   Stock ID
-   Room Number
-   Mobile IMEI Number
-   Managed By Employee

------------------------------------------------------------------------

## Payment Bill

Stores customer payment details.

-   Payment Bill ID
-   Customer Details
-   Purchased Mobile
-   IMEI Number
-   Total Paid Amount

------------------------------------------------------------------------

# 🔗 Database Relationships

-   Customer → Purchase
-   Customer → Payment Bill
-   Purchase → Mobile
-   Mobile → Stock
-   Supplier → Mobile
-   Employee → Supplier
-   Employee → Stock

------------------------------------------------------------------------

# 📂 Project Structure

``` text
Mobile-Shop-Management-System/
│
├── README.md
├── Mobile shop management system.sql
└── ERD.png
```

------------------------------------------------------------------------

# 🚀 How to Run

1.  Install Oracle SQL Developer or any SQL database tool.
2.  Create a new database/schema.
3.  Open the SQL script.
4.  Execute the script.
5.  Tables and sample data will be created automatically.

------------------------------------------------------------------------

# 📊 ER Diagram

The project includes an Entity Relationship Diagram (ERD) showing
relationships between all database tables.

------------------------------------------------------------------------

# 📚 Learning Concepts

-   Database Design
-   SQL DDL Commands
-   SQL DML Commands
-   Primary Keys
-   Foreign Keys
-   Relationships
-   Data Integrity
-   CRUD Operations

------------------------------------------------------------------------

# 🔮 Future Improvements

-   User Authentication
-   Sales Reports
-   Search & Filtering
-   Invoice Generation
-   Dashboard
-   Backup & Restore
-   GUI Application Integration

------------------------------------------------------------------------

# 👨‍💻 Author

**Muhammad Anas Murtaza**

GitHub: https://github.com/anasmurtaza

Linkedin: https://www.linkedin.com/in/m-anas-murtaza


Database \| SQL \| Machine Learning \| Software Development

------------------------------------------------------------------------

⭐ If you found this project useful, please give it a star on GitHub.
