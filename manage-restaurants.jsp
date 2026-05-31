<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.foodapp.models.Restaurant" %>
<%@ page import="com.foodapp.DAOImpl.RestaurantDAOImpl" %>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Manage Restaurants</title>

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{

    background:
    linear-gradient(
    rgba(0,0,0,0.75),
    rgba(0,0,0,0.75)
    ),

    url('https://images.unsplash.com/photo-1552566626-52f8b828add9?q=80&w=1974&auto=format&fit=crop');

    background-size:cover;

    background-position:center;

    background-attachment:fixed;

    color:white;

    min-height:100vh;
}

.navbar{

    display:flex;

    justify-content:space-between;

    align-items:center;

    padding:20px 40px;

    background:rgba(0,0,0,0.4);

    backdrop-filter:blur(10px);

    position:sticky;

    top:0;

    z-index:100;
}

.logo{

    font-size:32px;

    font-weight:bold;

    color:#ffd700;
}

.back-btn{

    text-decoration:none;

    background:#ffd700;

    color:black;

    padding:12px 22px;

    border-radius:10px;

    font-weight:bold;

    transition:0.3s;
}

.back-btn:hover{

    transform:scale(1.05);

    background:white;
}

.container{
    padding:40px;
}

.heading{

    font-size:45px;

    margin-bottom:40px;

    color:#ffd700;

    text-shadow:2px 2px 10px black;
}

.card-grid{

    display:grid;

    grid-template-columns:
    repeat(auto-fit,minmax(320px,1fr));

    gap:30px;
}

.card{

    background:rgba(255,255,255,0.1);

    backdrop-filter:blur(12px);

    border-radius:20px;

    overflow:hidden;

    box-shadow:0 8px 25px rgba(0,0,0,0.4);

    transition:0.3s;
}

.card:hover{

    transform:translateY(-10px);
}

.card img{

    width:100%;

    height:220px;

    object-fit:cover;
}

.card-content{
    padding:20px;
}

.card h3{

    margin-bottom:15px;

    font-size:28px;

    color:#ffd700;
}

.card p{

    margin-bottom:12px;

    color:#f1f1f1;

    font-size:16px;
}

.actions{

    display:flex;

    gap:10px;

    margin-top:25px;

    flex-wrap:wrap;
}

.btn{

    text-decoration:none;

    padding:10px 16px;

    border-radius:10px;

    font-weight:bold;

    transition:0.3s;

    display:inline-block;
}

.menu-btn{

    background:#4caf50;

    color:white;
}

.edit-btn{

    background:#ff9800;

    color:white;
}

.delete-btn{

    background:#f44336;

    color:white;
}

.btn:hover{

    transform:scale(1.05);
}

</style>

</head>

<body>

<div class="navbar">

<div class="logo">

👑 Super Admin Panel

</div>

<a href="admin-dashboard.jsp"
class="back-btn">

⬅ Back Dashboard

</a>

</div>


<div class="container">

<h1 class="heading">

🍽 Manage Restaurants

</h1>

<div class="card-grid">

<%

RestaurantDAOImpl restaurantDAO =
new RestaurantDAOImpl();

List<Restaurant> allRestaurants =
restaurantDAO.getAllRestaurants();

if(allRestaurants != null){

for(Restaurant restaurant : allRestaurants){

%>

<div class="card">

<img src="<%= restaurant.getImagepath() %>">

<div class="card-content">

<h3>

<%= restaurant.getName() %>

</h3>

<p>

📍 <%= restaurant.getAddress() %>

</p>

<p>

🍜 <%= restaurant.getCusinetype() %>

</p>

<p>

⭐ <%= restaurant.getRating() %>

</p>

<p>

🕒 Delivery Time:
<%= restaurant.getDeliverytime() %>

</p>

<div class="actions">

<a href="menu?restaurantId=<%= restaurant.getRestaurantid() %>"

class="btn menu-btn">

🍴 View Menu

</a>


<a href="edit-restaurant.jsp?restaurantId=<%= restaurant.getRestaurantid() %>"

class="btn edit-btn">

✏ Edit

</a>


<a href="deleteRestaurant?restaurantId=<%= restaurant.getRestaurantid() %>"

class="btn delete-btn">

🗑 Delete

</a>

</div>

</div>

</div>

<%
}
}
%>

</div>

</div>

</body>

</html>