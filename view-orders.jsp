<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@page import="java.sql.*"%>
<%@page import="com.foodapp.util.DBConnection"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>View Orders</title>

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
    rgba(0,0,0,0.8),
    rgba(0,0,0,0.8)
    ),

    url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?q=80&w=2070&auto=format&fit=crop');

    background-size:cover;

    background-position:center;

    background-attachment:fixed;

    min-height:100vh;

    padding:40px;

    color:white;
}

h1{

    color:#ffd700;

    margin-bottom:30px;

    font-size:42px;
}

.table-container{

    background:rgba(255,255,255,0.1);

    backdrop-filter:blur(10px);

    padding:30px;

    border-radius:20px;

    box-shadow:0 8px 25px rgba(0,0,0,0.4);
}

table{

    width:100%;

    border-collapse:collapse;
}

th{

    background:#ffd700;

    color:black;

    padding:15px;

    font-size:18px;
}

td{

    padding:15px;

    text-align:center;

    border-bottom:1px solid rgba(255,255,255,0.2);
}

tr:hover{

    background:rgba(255,255,255,0.08);
}

.back-btn{

    display:inline-block;

    margin-top:30px;

    text-decoration:none;

    background:#ffd700;

    color:black;

    padding:12px 22px;

    border-radius:10px;

    font-weight:bold;

    transition:0.3s;
}

.back-btn:hover{

    background:white;

    transform:scale(1.05);
}

.status{

    padding:6px 12px;

    border-radius:8px;

    font-weight:bold;
}

.pending{

    background:orange;

    color:black;
}

.delivered{

    background:lightgreen;

    color:black;
}

</style>

</head>

<body>

<h1>🧾 Customer Orders</h1>

<div class="table-container">

<table>

<tr>

<th>Order ID</th>

<th>Customer</th>

<th>Restaurant</th>

<th>Food Item</th>

<th>Quantity</th>

<th>Total Price</th>

<th>Status</th>

</tr>

<%

try{

Connection con = DBConnection.getConnection();

String query =
"SELECT " +
"o.orderid, " +
"u.name AS customer_name, " +
"r.name AS restaurant_name, " +
"m.itemname, " +
"oi.quantity, " +
"oi.totalamount, " +
"o.status " +

"FROM `order` o " +

"LEFT JOIN user u " +
"ON o.userid = u.userid " +

"LEFT JOIN restaurant r " +
"ON o.restaurantid = r.restaurantid " +

"LEFT JOIN order_item oi " +
"ON o.orderid = oi.orderid " +

"LEFT JOIN menu m " +
"ON oi.menuid = m.menuid " +

"ORDER BY o.orderid DESC";

PreparedStatement pstmt =
con.prepareStatement(query);

ResultSet rs =
pstmt.executeQuery();

while(rs.next()){

%>

<tr>

<td>
<%= rs.getInt("orderid") %>
</td>

<td>
<%= rs.getString("customer_name") %>
</td>

<td>
<%= rs.getString("restaurant_name") %>
</td>

<td>
<%= rs.getString("itemname") %>
</td>

<td>
<%= rs.getInt("quantity") %>
</td>

<td>
₹ <%= rs.getInt("totalamount") %>
</td>

<td>

<span class="status <%= rs.getString("status").equalsIgnoreCase("Delivered") ? "delivered" : "pending" %>">

<%= rs.getString("status") %>

</span>

</td>

</tr>

<%
}

con.close();

}
catch(Exception e){

e.printStackTrace();
}
%>

</table>

<a href="admin-dashboard.jsp" class="back-btn">

⬅ Back to Dashboard

</a>

</div>

</body>
</html>