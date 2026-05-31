<%@page import="java.util.List"%>

<%@page import="com.foodapp.models.User"%>
<%@page import="com.foodapp.models.Restaurant"%>
<%@page import="com.foodapp.models.Menu"%>
<%@ page import="com.foodapp.DAOImpl.OrderDAOImpl" %>
<%@page import="com.foodapp.DAOImpl.UserDAOImpl"%>
<%@page import="com.foodapp.DAOImpl.RestaurantDAOImpl"%>
<%@page import="com.foodapp.DAOImpl.MenuDAOImpl"%>

<%@page import="java.sql.*"%>
<%@page import="com.foodapp.util.DBConnection"%>

<%@ page contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Analytics Dashboard</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial;
}

body{

    background:
    linear-gradient(
    rgba(0,0,0,0.8),
    rgba(0,0,0,0.8)
    ),

    url('https://images.unsplash.com/photo-1556740749-887f6717d7e4?q=80&w=2070&auto=format&fit=crop');

    background-size:cover;

    background-attachment:fixed;

    color:white;

    min-height:100vh;

    padding:40px;
}

h1{

    color:#ffd700;

    margin-bottom:40px;

    font-size:45px;
}

.dashboard{

    display:grid;

    grid-template-columns:
    repeat(auto-fit,minmax(250px,1fr));

    gap:30px;
}

.card{

    background:rgba(255,255,255,0.1);

    backdrop-filter:blur(10px);

    padding:35px;

    border-radius:20px;

    text-align:center;

    transition:0.3s;

    box-shadow:0 8px 25px rgba(0,0,0,0.4);
}

.card:hover{

    transform:translateY(-10px);
}

.card h2{

    margin-bottom:20px;

    color:#ffd700;

    font-size:28px;
}

.card p{

    font-size:40px;

    font-weight:bold;
}

.back-btn{

    display:inline-block;

    margin-top:40px;

    text-decoration:none;

    background:#ffd700;

    color:black;

    padding:14px 24px;

    border-radius:12px;

    font-weight:bold;
}

</style>

</head>

<body>

<%

UserDAOImpl userDAO =
new UserDAOImpl();

RestaurantDAOImpl restaurantDAO =
new RestaurantDAOImpl();

MenuDAOImpl menuDAO =
new MenuDAOImpl();

OrderDAOImpl orderDAO =
new OrderDAOImpl();

List<User> users =
userDAO.getAllUsers();

List<Restaurant> restaurants =
restaurantDAO.getAllRestaurants();

List<Menu> menus =
menuDAO.getAllMenu();

int totalUsers =
users.size();

int totalRestaurants =
restaurants.size();

int totalMenus =
menus.size();

int totalOrders =
orderDAO.getTotalOrders();

double totalRevenue =
orderDAO.getTotalRevenue();

%>

<h1>📊 Platform Analytics</h1>

<div class="dashboard">

<div class="card">

<h2>👥 Users</h2>

<p>

<%= totalUsers %>

</p>

</div>


<div class="card">

<h2>🍽 Restaurants</h2>

<p>

<%= totalRestaurants %>

</p>

</div>


<div class="card">

<h2>🍔 Menu Items</h2>

<p>

<%= totalMenus %>

</p>

</div>


<div class="card">

<h2>📦 Orders</h2>

<p>

<%= totalOrders %>

</p>

</div>


<div class="card">

<h2>💰 Revenue</h2>

<p>

₹ <%= totalRevenue %>

</p>

</div>

</div>

<a href="admin-dashboard.jsp"

class="back-btn">

⬅ Back Dashboard

</a>

</body>

</html>