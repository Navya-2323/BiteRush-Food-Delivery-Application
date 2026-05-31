<%@page import="java.util.List"%>
<%@page import="com.foodapp.models.Restaurant"%>
<%@page import="com.foodapp.models.Menu"%>
<%@page import="com.foodapp.DAOImpl.RestaurantDAOImpl"%>
<%@page import="com.foodapp.DAOImpl.MenuDAOImpl"%>

<%@ page contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Restaurant Dashboard</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{

    font-family:Arial;

    background:
    linear-gradient(
    rgba(0,0,0,0.82),
    rgba(0,0,0,0.82)
    ),

    url('https://images.unsplash.com/photo-1552566626-52f8b828add9?q=80&w=1974&auto=format&fit=crop');

    background-size:cover;
    background-attachment:fixed;

    color:white;
}

.container{
    padding:40px;
}

.top-bar{

    display:flex;

    justify-content:space-between;

    align-items:center;

    margin-bottom:40px;
}

h1{
    font-size:42px;
    color:#ffffff;
}

.top-actions{
    display:flex;
    gap:15px;
}

.logout-btn{

    text-decoration:none;

    background:#ff5e62;

    color:white;

    padding:12px 22px;

    border-radius:12px;

    font-weight:bold;

    transition:0.3s;
}

.logout-btn:hover{
    background:#ff3b3f;
}

.orders-btn{

    text-decoration:none;

    background:#ffcc70;

    color:black;

    padding:12px 22px;

    border-radius:12px;

    font-weight:bold;

    transition:0.3s;
}

.orders-btn:hover{
    transform:scale(1.05);
}

.restaurant-card{

    background:rgba(255,255,255,0.10);

    backdrop-filter:blur(12px);

    padding:30px;

    border-radius:25px;

    margin-bottom:50px;

    box-shadow:0 8px 20px rgba(0,0,0,0.4);
}

.restaurant-name{

    font-size:34px;

    margin-bottom:30px;

    color:#ffcc70;
}

/* GRID LAYOUT */

.menu-grid{

    display:grid;

    grid-template-columns:
    repeat(auto-fit,minmax(320px,1fr));

    gap:25px;
}

.food-item{

    background:rgba(255,255,255,0.08);

    border-radius:20px;

    overflow:hidden;

    transition:0.3s;

    box-shadow:0 5px 15px rgba(0,0,0,0.4);
}

.food-item:hover{

    transform:translateY(-6px);

    background:rgba(255,255,255,0.12);
}

.food-item img{

    width:100%;

    height:220px;

    object-fit:cover;
}

.food-content{
    padding:20px;
}

.food-content h3{

    font-size:24px;

    margin-bottom:12px;

    color:#ffcc70;
}

.food-content p{

    margin-bottom:18px;

    font-size:18px;
}

.actions{

    display:flex;

    gap:12px;
}

.btn{

    text-decoration:none;

    border:none;

    padding:10px 18px;

    border-radius:10px;

    cursor:pointer;

    color:white;

    font-weight:bold;

    transition:0.3s;
}

.edit-btn{
    background:#ff9800;
}

.edit-btn:hover{
    background:#ffb133;
}

.delete-btn{
    background:#f44336;
}

.delete-btn:hover{
    background:#ff6659;
}

.add-btn{

    background:#00b894;

    margin-top:25px;

    display:inline-block;
}

.add-btn:hover{
    background:#00d6a6;
}

</style>

</head>

<body>

<div class="container">

<div class="top-bar">

<h1>🍽 Restaurant Admin Dashboard</h1>

<div class="top-actions">

<a href="restaurant-orders.jsp"
class="orders-btn">

📦 View Orders

</a>

<a href="logout"
class="logout-btn">

🚪 Logout

</a>

</div>

</div>

<%

RestaurantDAOImpl restaurantDAO =
new RestaurantDAOImpl();

MenuDAOImpl menuDAO =
new MenuDAOImpl();

List<Restaurant> restaurants =
restaurantDAO.getAllRestaurants();

for(Restaurant restaurant : restaurants){

%>

<div class="restaurant-card">

<h2 class="restaurant-name">

<%= restaurant.getName() %>

</h2>

<div class="menu-grid">

<%

List<Menu> menuList =
menuDAO.getMenuByRestaurantId(
restaurant.getRestaurantid()
);

for(Menu menu : menuList){

%>

<div class="food-item">

<img src="<%= menu.getImagepath() %>">

<div class="food-content">

<h3>
<%= menu.getItemname() %>
</h3>

<p>
₹ <%= menu.getPrice() %>
</p>

<div class="actions">

<a class="btn edit-btn"

href="update-menu.jsp?menuid=<%=menu.getMenuid()%>">

✏ Edit

</a>

<a class="btn delete-btn"

href="deleteMenu?menuid=<%=menu.getMenuid()%>">

🗑 Delete

</a>

</div>

</div>

</div>

<%
}
%>

</div>

<a class="btn add-btn"

href="add-food.jsp?restaurantid=<%=restaurant.getRestaurantid()%>">

➕ Add Food

</a>

</div>

<%
}
%>

</div>

</body>
</html>