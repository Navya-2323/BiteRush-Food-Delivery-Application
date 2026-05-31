<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="com.foodapp.util.DBConnection"%>
<%@page import="com.foodapp.models.User"%>

<%
User user = (User)session.getAttribute("user");

if(user == null){

    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>My Orders</title>

<style>

body{

    font-family:Arial;

    background:#111;

    color:white;

    padding:40px;
}

h1{

    color:gold;

    margin-bottom:30px;
}

table{

    width:100%;

    border-collapse:collapse;

    background:#222;
}

th{

    background:gold;

    color:black;

    padding:15px;
}

td{

    padding:15px;

    text-align:center;

    border-bottom:1px solid #444;
}

.cancel-btn{

    text-decoration:none;

    background:red;

    color:white;

    padding:8px 14px;

    border-radius:8px;
}

.home-btn{

    display:inline-block;

    margin-top:25px;

    text-decoration:none;

    background:gold;

    color:black;

    padding:12px 20px;

    border-radius:10px;

    font-weight:bold;
}

</style>

</head>

<body>

<h1>📦 My Orders</h1>

<table>

<tr>

<th>Order ID</th>

<th>Restaurant</th>

<th>Food Item</th>

<th>Quantity</th>

<th>Total</th>

<th>Status</th>

<th>Action</th>

</tr>

<%

try{

Connection con = DBConnection.getConnection();

String query =

"SELECT o.orderid, r.name AS restaurant_name, "
+
"m.itemname, oi.quantity, oi.totalamount, o.status "
+
"FROM `order` o "
+
"JOIN restaurant r "
+
"ON o.restaurantid = r.restaurantid "
+
"JOIN order_item oi "
+
"ON o.orderid = oi.orderid "
+
"JOIN menu m "
+
"ON oi.menuid = m.menuid "
+
"WHERE o.userid=? "
+
"ORDER BY o.orderid DESC";

PreparedStatement pstmt =
con.prepareStatement(query);

pstmt.setInt(1, user.getUserid());

ResultSet rs = pstmt.executeQuery();

while(rs.next()){

%>

<tr>

<td>
<%= rs.getInt("orderid") %>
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
<%= rs.getString("status") %>
</td>

<td>

<%
if(!rs.getString("status").equalsIgnoreCase("Delivered")){
%>

<a class="cancel-btn"

href="cancelOrder?orderid=<%=rs.getInt("orderid")%>">

Cancel

</a>

<%
}
else{
%>

Delivered

<%
}
%>

</td>

</tr>

<%
}

}
catch(Exception e){

e.printStackTrace();
}
%>

</table>

<a href="home" class="home-btn">

🏠 Back Home

</a>

</body>

</html>