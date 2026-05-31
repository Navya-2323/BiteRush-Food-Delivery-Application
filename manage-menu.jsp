<%@page import="java.util.List"%>
<%@page import="com.foodapp.models.Menu"%>
<%@page import="com.foodapp.models.Restaurant"%>
<%@page import="com.foodapp.DAOImpl.MenuDAOImpl"%>
<%@page import="com.foodapp.DAOImpl.RestaurantDAOImpl"%>

<%@ page contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Manage Menu</title>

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

    url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?q=80&w=2070&auto=format&fit=crop');

    background-size:cover;

    background-attachment:fixed;

    color:white;

    min-height:100vh;

    padding:40px;
}

h1{

    color:#ffd700;

    margin-bottom:35px;

    font-size:42px;
}

.table-container{

    background:rgba(255,255,255,0.1);

    backdrop-filter:blur(10px);

    padding:30px;

    border-radius:20px;
}

table{

    width:100%;

    border-collapse:collapse;
}

th{

    background:#ffd700;

    color:black;

    padding:15px;
}

td{

    padding:15px;

    text-align:center;

    border-bottom:1px solid rgba(255,255,255,0.2);
}

tr:hover{

    background:rgba(255,255,255,0.08);
}

.food-img{

    width:80px;

    height:80px;

    object-fit:cover;

    border-radius:12px;
}

.btn{

    text-decoration:none;

    padding:10px 18px;

    border-radius:10px;

    font-weight:bold;

    color:white;
}

.delete-btn{

    background:#f44336;
}

.back-btn{

    display:inline-block;

    margin-top:30px;

    background:#ffd700;

    color:black;
}

</style>

</head>

<body>

<h1>🍔 Manage Menu</h1>

<div class="table-container">

<table>

<tr>

<th>Image</th>

<th>Restaurant</th>

<th>Food Item</th>

<th>Price</th>

<th>Status</th>

<th>Action</th>

</tr>

<%

MenuDAOImpl menuDAO =
new MenuDAOImpl();

RestaurantDAOImpl restaurantDAO =
new RestaurantDAOImpl();

List<Menu> menuList =
menuDAO.getAllMenu();

for(Menu menu : menuList){

Restaurant restaurant =
restaurantDAO.getRestaurantById(
menu.getRestaurantid()
);

%>

<tr>

<td>

<img src="<%= menu.getImagepath() %>"

class="food-img">

</td>

<td>

<%= restaurant.getName() %>

</td>

<td>

<%= menu.getItemname() %>

</td>

<td>

₹ <%= menu.getPrice() %>

</td>

<td>

<%= menu.getIsavailable() %>

</td>

<td>

<a href="deleteMenu?menuid=<%=menu.getMenuid()%>"

class="btn delete-btn">

Delete

</a>

</td>

</tr>

<%
}
%>

</table>

<a href="admin-dashboard.jsp"

class="btn back-btn">

⬅ Back Dashboard

</a>

</div>

</body>

</html>