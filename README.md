# 🍔 BiteRush - Food Delivery Application

BiteRush is a full-stack Food Delivery Web Application developed using Java, JSP, Servlets, JDBC, MySQL, HTML, CSS, and JavaScript. The platform enables customers to browse restaurants, place orders, track deliveries, while providing dedicated dashboards for Restaurant Admins, Delivery Partners, and Super Admins.

---

## 🚀 Features

### 👤 Customer Module
- User Registration & Login
- Browse Restaurants
- View Restaurant Menus
- Add Items to Cart
- Update Cart Quantity
- Checkout & Place Orders
- Manage Delivery Address
- View Order History
- Track Order Status

### 🍽️ Restaurant Admin Module
- Restaurant Dashboard
- Add New Menu Items
- Update Existing Menu Items
- Delete Menu Items
- View Incoming Orders
- Update Order Status
  - Accepted
  - Rejected
  - Preparing
  - Out For Delivery
  - Delivered

### 🚚 Delivery Partner Module
- View Assigned Orders
- Update Delivery Status
- Delivery Dashboard

### 👨‍💼 Super Admin Module
- Manage Users
- Manage Restaurants
- Manage Menu Items
- View All Orders
- Platform Analytics Dashboard
- Revenue Monitoring
- Total Orders Tracking

---

## 🛠️ Tech Stack

### Frontend
- HTML5
- CSS3
- JavaScript
- JSP

### Backend
- Java
- Servlets
- JDBC

### Database
- MySQL

### Server
- Apache Tomcat 10

### IDE
- Eclipse IDE

---

## 📂 Project Structure

```
Food App Project
│
├── DAO Layer
│   ├── UserDAO
│   ├── RestaurantDAO
│   ├── MenuDAO
│   ├── OrderDAO
│
├── DAO Implementations
│   ├── UserDAOImpl
│   ├── RestaurantDAOImpl
│   ├── MenuDAOImpl
│   ├── OrderDAOImpl
│
├── Models
│   ├── User
│   ├── Restaurant
│   ├── Menu
│   ├── Cart
│   ├── CartItem
│   ├── Order
│   ├── OrderItem
│   └── Address
│
├── Servlets
│   ├── LoginServlet
│   ├── HomeServlet
│   ├── MenuServlet
│   ├── CartServlet
│   ├── CheckoutServlet
│   ├── SearchServlet
│   ├── AddFoodServlet
│   ├── UpdateMenuServlet
│   ├── DeleteMenuServlet
│   ├── UpdateOrderStatusServlet
│   ├── DeliveryDashboardServlet
│   └── More...
│
├── JSP Pages
│   ├── index.jsp
│   ├── login.jsp
│   ├── home.jsp
│   ├── menu.jsp
│   ├── cart.jsp
│   ├── checkout.jsp
│   ├── my-orders.jsp
│   ├── analytics.jsp
│   ├── restaurant-dashboard.jsp
│   ├── restaurant-orders.jsp
│   └── More...
│
└── MySQL Database
    └── foodapp.sql
```

---

## 🗄️ Database Tables

- user
- restaurant
- menu
- order
- order_item
- address

---

## 🔄 Order Workflow

```text
Customer Places Order
          │
          ▼
Order Created
          │
          ▼
Restaurant Accepts Order
          │
          ▼
Preparing
          │
          ▼
Out For Delivery
          │
          ▼
Delivered
```

---

## 📊 Analytics Dashboard

The Super Admin Analytics Dashboard displays:

- Total Users
- Total Restaurants
- Total Menu Items
- Total Orders
- Total Revenue Generated

All analytics are fetched dynamically from the MySQL database.

---

## ⚙️ Installation Steps

### 1️⃣ Clone Repository

```bash
git clone https://github.com/Navya-2323/BiteRush-Food-Delivery-Application.git
```

### 2️⃣ Import Project

- Open Eclipse
- Import Existing Dynamic Web Project

### 3️⃣ Configure Database

Create MySQL database:

```sql
CREATE DATABASE foodapp;
```

Import:

```sql
foodapp.sql
```

### 4️⃣ Update Database Credentials

Modify DBConnection.java:

```java
String url = "jdbc:mysql://localhost:3306/foodapp";
String username = "root";
String password = "your_password";
```

### 5️⃣ Add MySQL Connector

Add:

```
mysql-connector-j-9.3.0.jar
```

to project's build path.

### 6️⃣ Run Server

- Configure Apache Tomcat 10
- Run Project

Access:

```
http://localhost:8080/FOODAPP
```

---

## 📸 Key Modules

✅ Customer Ordering System

✅ Cart Management

✅ Restaurant Order Management

✅ Delivery Tracking

✅ Super Admin Dashboard

✅ Revenue Analytics

✅ User & Restaurant Management

---

## 👩‍💻 Author

**Navya M**

- GitHub: https://github.com/Navya-2323
- LinkedIn: [www.linkedin.com/in/navya-m-266579284](https://www.linkedin.com/in/navya-m-9b91b8269/)

---

## ⭐ Future Enhancements

- Online Payment Gateway Integration
- Real-Time Delivery Tracking
- Email Notifications
- Restaurant-wise Analytics
- Sales Reports
- Rating & Review System
- Coupon & Discount Management
