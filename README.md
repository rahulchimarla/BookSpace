







BookSpace – Online Bookstore Management Platform
BookSpace is a Java Full Stack web application developed to provide an integrated platform for online book purchasing and bookstore administration.

The application enables customers to browse books, search for titles, manage shopping carts and wishlists, place orders, and submit book reviews. It also provides an administrative interface for managing books, authors, categories, users, orders, inventory, and payment records.

The project follows the Model–View–Controller (MVC) architecture and uses Spring MVC, Spring JDBC, JSP, and MySQL.

Table of Contents
Key Features
Technology Stack
Application Architecture
Project Modules
Database Design
Application Workflow
Installation and Setup
Payment Information
Future Enhancements
Developer
Key Features
Customer Module
Customer registration and authentication.
Browse and search available books.
View detailed book information.
Add books to the shopping cart.
Update quantities and remove cart items.
Add and manage wishlist items.
Place orders and view order history.
View individual order details.
Cancel eligible orders.
Submit, update, and delete book reviews.
View book ratings and customer reviews.
Admin Module
Administrator authentication.
Dashboard with application statistics.
Book management (Create, Read, Update, Delete).
Author and category management.
Registered customer management.
Order monitoring and status management.
Inventory and stock management.
Low-stock and out-of-stock monitoring.
Payment record management.
Customer review moderation.
Security and Business Logic
Password hashing using PBKDF2.
Role-based access control for customers and administrators.
Session-based authentication.
Server-side input validation.
Book stock availability verification.
Transaction management during checkout.
Prevention of unauthorized customer access to administrative functionality.
Technology Stack
Category	Technology
Programming Language	Java
Frontend	HTML5, CSS3, JavaScript
UI Framework	Bootstrap
Backend Framework	Spring MVC
Database Connectivity	Spring JDBC
Database	MySQL
Database Management Tool	MySQL Workbench
View Technology	JSP, JSTL
Application Server	Apache Tomcat 11
Build and Dependency Management	Maven
Development Environment	Eclipse IDE
Version Control	Git and GitHub
Application Architecture
BookSpace follows a layered MVC architecture that separates presentation, request handling, business logic, and database operations.

                 CLIENT / BROWSER
                         |
                         v
                  PRESENTATION
                    JSP / JSTL
                         |
                         v
                   SPRING MVC
                         |
                         v
                    CONTROLLER
                         |
                         v
                      SERVICE
                   BUSINESS LOGIC
                         |
                         v
                        DAO
                    SPRING JDBC
                         |
                         v
                     DATABASE
                       MYSQL
Architecture Components
Layer	Responsibility
Model	Represents application entities and data.
View	Displays application pages using JSP and JSTL.
Controller	Handles HTTP requests and coordinates application operations.
Service	Implements business logic, validation, and transaction-related operations.
DAO	Handles database operations using Spring JDBC.
Database	Stores application data in MySQL.
Project Modules
Module	Description
Authentication	Customer and administrator login and registration
Book Management	Book creation, modification, deletion, and search
Author Management	Author information management
Category Management	Book category management
User Management	Customer account administration
Cart Management	Shopping cart operations
Wishlist Management	Save and manage favourite books
Order Management	Checkout, order history, and order tracking
Payment Management	Payment records and payment status
Inventory Management	Stock updates and availability monitoring
Review Management	Customer ratings and book reviews
Admin Dashboard	Administrative statistics and management overview
Database Design
Database Name: bookstore_db

The application uses MySQL for persistent data storage.

Main Database Tables
Table Name	Purpose
users	Stores customer and administrator information
books	Stores book details and stock information
authors	Stores author information
categories	Stores book categories
carts	Stores customer shopping carts
cart_items	Stores books added to shopping carts
wishlists	Stores customer wishlists
wishlist_items	Stores books saved in wishlists
orders	Stores customer order information
order_items	Stores individual items in an order
payments	Stores payment information and status
reviews	Stores customer ratings and reviews
Application Workflow
The typical customer purchasing workflow is:

Customer registers an account.
Customer logs into BookSpace.
Customer browses or searches for books.
Customer views book details and availability.
Customer adds selected books to the shopping cart.
Customer proceeds to checkout.
The application validates available stock.
An order and its order items are created.
Book inventory is updated.
A payment record is generated.
The shopping cart is cleared.
Customer can view order history and track order status.
Installation and Setup
Follow these instructions to run BookSpace locally.

Prerequisites
Install the following:

Java JDK 25
Eclipse IDE
Apache Tomcat 11
MySQL Server
MySQL Workbench
Apache Maven
1. Clone the Repository
git clone https://github.com/YOUR_USERNAME/BookSpace.git
2. Import the Project into Eclipse
Open Eclipse IDE.
Select File → Import.
Choose Maven → Existing Maven Projects.
Browse to the cloned project directory.
Select the project and click Finish.
Allow Maven to download the required dependencies.
3. Create the Database
Open MySQL Workbench and execute:

CREATE DATABASE bookstore_db;
Import or execute the database schema SQL script included in the repository to create the required tables.

4. Configure Database Connectivity
Locate the database configuration file:

src/main/java/com/bookstore/config/DatabaseConfig.java
Configure the MySQL connection details.

Example JDBC URL:

jdbc:mysql://localhost:3306/bookstore_db
Update the database username and password according to your local MySQL configuration.

Important: Never commit database passwords or other sensitive credentials to GitHub. Use environment variables or an external configuration file.

5. Build the Project
Open a terminal in the project directory and execute:

mvn clean install
6. Configure Apache Tomcat
Configure Apache Tomcat 11 in Eclipse.
Right-click the BookSpace project.
Select Run As → Run on Server.
Choose Apache Tomcat 11.
Start the server.
7. Access the Application
Open your browser:

http://localhost:8080/OnlineBookStore/
The application URL may differ depending on the configured Tomcat context path.

Payment Information
The current implementation supports Cash on Delivery (COD) payment records and administrative payment-status management.

An external online payment gateway has not yet been integrated.

Future Enhancements
The following improvements are planned for future versions:

Integration with an online payment gateway.
Email notifications for order updates.
Book cover image upload functionality.
Advanced search, filtering, and sorting.
Pagination for book listings.
Sales analytics and reporting.
Cloud deployment.
REST API integration.
Developer
Project: BookSpace – Online Bookstore Management Platform
Developer: Rahul
Project Type: Java Full Stack Web Application
Academic Background: B.Tech 

License
This project is developed for educational and portfolio purposes.

Thank you for exploring BookSpace!





