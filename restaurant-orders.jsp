<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="com.foodapp.util.DBConnection"%>

<%
Connection con = DBConnection.getConnection();

String query =

"SELECT o.orderid, " +
"r.name AS restaurantname, " +
"u.name, " +
"m.itemname, " +
"oi.quantity, " +
"oi.totalamount, " +
"o.status " +

"FROM `order` o " +

"JOIN order_item oi " +
"ON o.orderid = oi.orderid " +

"JOIN menu m " +
"ON oi.menuid = m.menuid " +

"JOIN user u " +
"ON o.userid = u.userid " +

"JOIN restaurant r " +
"ON o.restaurantid = r.restaurantid " +

"ORDER BY r.name ASC, o.orderid DESC";

PreparedStatement ps =
con.prepareStatement(query);

ResultSet rs =
ps.executeQuery();

String currentRestaurant = "";
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Restaurant Orders</title>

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

    url('https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?q=80&w=2070');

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

    margin-bottom:30px;
}

h1{

    color:#ffcc70;

    font-size:42px;
}

.home-btn{

    text-decoration:none;

    background:#ff5e62;

    color:white;

    padding:12px 22px;

    border-radius:12px;

    font-weight:bold;
}

table{

    width:100%;

    border-collapse:collapse;

    background:rgba(255,255,255,0.08);

    backdrop-filter:blur(12px);

    border-radius:20px;

    overflow:hidden;
}

th{

    background:#ff5e62;

    color:white;

    padding:20px;

    font-size:18px;
}

td{

    padding:22px;

    text-align:center;

    border-bottom:1px solid rgba(255,255,255,0.08);
}

.status{

    font-weight:bold;

    font-size:16px;
}

form{

    display:flex;

    gap:10px;

    justify-content:center;

    flex-wrap:wrap;
}

.btn{

    border:none;

    padding:10px 15px;

    border-radius:10px;

    cursor:pointer;

    color:white;

    font-weight:bold;
}

.accept{
    background:#28a745;
}

.reject{
    background:#dc3545;
}

.prepare{
    background:#00c9a7;
}

.deliverybtn{
    background:#1e90ff;
}

.done{
    background:#7b68ee;
}

tr:hover{

    background:rgba(255,255,255,0.05);
}

.restaurant-heading{

    background:#ffd700;

    color:black;

    font-size:28px;

    font-weight:bold;

    text-align:left;

    padding:18px;
}

</style>

</head>

<body>

<div class="container">

<div class="top-bar">

<h1>

Restaurant Orders

</h1>

<a href="restaurant-dashboard.jsp"
class="home-btn">

← Back To Dashboard

</a>

</div>

<table>

<tr>

<th>Order ID</th>
<th>Customer</th>
<th>Food Item</th>
<th>Quantity</th>
<th>Total</th>
<th>Status</th>
<th>Update</th>

</tr>

<%
while(rs.next())
{

String restaurantName =
rs.getString("restaurantname");

if(!restaurantName.equals(currentRestaurant))
{

currentRestaurant = restaurantName;
%>

<tr>

<td colspan="7"
class="restaurant-heading">

🍴 <%= currentRestaurant %>

</td>

</tr>

<%
}
%>

<tr>

<td>

<%=rs.getInt("orderid")%>

</td>

<td>

<%=rs.getString("name")%>

</td>

<td>

<%=rs.getString("itemname")%>

</td>

<td>

<%=rs.getInt("quantity")%>

</td>

<td>

&#8377; <%=rs.getInt("totalamount")%>

</td>

<td class="status">

<%=rs.getString("status")%>

</td>

<td>

<form action="UpdateOrderStatusServlet"
method="post">

<input type="hidden"
name="orderId"
value="<%=rs.getInt("orderid")%>">

<button class="btn accept"
name="status"
value="Accepted">

Accept

</button>

<button class="btn reject"
name="status"
value="Rejected">

Reject

</button>

<button class="btn prepare"
name="status"
value="Preparing">

Preparing

</button>

<button class="btn deliverybtn"
name="status"
value="Out For Delivery">

Out For Delivery

</button>

<button class="btn done"
name="status"
value="Delivered">

Delivered

</button>

</form>

</td>

</tr>

<%
}
%>

</table>

</div>

</body>

</html>