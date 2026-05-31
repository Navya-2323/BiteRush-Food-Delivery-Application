<%@page import="java.util.List"%>
<%@page import="com.foodapp.models.User"%>
<%@page import="com.foodapp.DAOImpl.UserDAOImpl"%>

<%@ page contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Manage Users</title>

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

    url('https://images.unsplash.com/photo-1522202176988-66273c2fd55f?q=80&w=2071&auto=format&fit=crop');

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

.role{

    padding:8px 14px;

    border-radius:10px;

    font-weight:bold;
}

.customer{
    background:#4caf50;
}

.admin{
    background:#ff9800;
}

.superadmin{
    background:#f44336;
}

.delivery{
    background:#2196f3;
}

.btn{

    text-decoration:none;

    padding:10px 18px;

    border-radius:10px;

    font-weight:bold;

    color:white;

    transition:0.3s;
}

.delete-btn{

    background:#f44336;
}

.delete-btn:hover{

    transform:scale(1.05);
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

<h1>👥 Manage Users</h1>

<div class="table-container">

<table>

<tr>

<th>User ID</th>

<th>Name</th>

<th>Email</th>

<th>Phone</th>

<th>Role</th>

<th>Action</th>

</tr>

<%

UserDAOImpl dao =
new UserDAOImpl();

List<User> users =
dao.getAllUsers();

for(User user : users){

String roleClass = "";

if(user.getRole().equals("Customer")){

    roleClass = "customer";
}

else if(user.getRole().equals("Restaurant Admin")){

    roleClass = "admin";
}

else if(user.getRole().equals("Super Admin")){

    roleClass = "superadmin";
}

else{

    roleClass = "delivery";
}

%>

<tr>

<td>
<%= user.getUserid() %>
</td>

<td>
<%= user.getName() %>
</td>

<td>
<%= user.getEmail() %>
</td>

<td>
<%= user.getPhonenumber() %>
</td>

<td>

<span class="role <%=roleClass%>">

<%= user.getRole() %>

</span>

</td>

<td>

<a href="deleteUser?userid=<%=user.getUserid()%>"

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