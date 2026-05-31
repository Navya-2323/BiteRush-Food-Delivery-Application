<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Super Admin Dashboard</title>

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

    url('https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?q=80&w=2070&auto=format&fit=crop');

    background-size:cover;

    background-position:center;

    background-attachment:fixed;

    min-height:100vh;

    color:white;
}

.container{
    padding:50px;
}

.top-bar{

    display:flex;

    justify-content:vertical;

    align-items:center;

    margin-bottom:40px;
}

h1{

    color:#ffd700;

    font-size:45px;
}

.logout-btn{

    text-decoration:none;

    background:#ff4d4d;

    color:white;

    padding:12px 22px;

    border-radius:10px;

    font-weight:bold;
}

.card{

    background:rgba(255,255,255,0.1);

    backdrop-filter:blur(10px);

    padding:35px;

    border-radius:20px;

    margin-bottom:30px;
}

.card h2{

    margin-bottom:25px;

    font-size:30px;
}

.actions{

    display:flex;

    gap:20px;

    flex-wrap:wrap;
}

.btn{

    text-decoration:none;

    background:#ffd700;

    color:black;

    padding:10px 2px;

    border-radius:12px;

    font-weight:bold;
}

.stats{

    display:flex;

    gap:5px;

    margin-top:20px;

    flex-wrap:wrap;
}

.stat-box{

    flex:3;

    min-width:220px;

    background:rgba(255,255,255,0.08);

    padding:15px;

    border-radius:15px;

    text-align:center;
}

.stat-box h4{

    color:#ffd700;

    margin-bottom:15px;
}

.stat-box p{

    font-size:28px;

    font-weight:bold;
}

</style>

</head>

<body>

<div class="container">

<div class="top-bar">

<h1>👑 Super Admin Dashboard</h1>

<a href="logout" class="logout-btn">

🚪 Logout

</a>

</div>

<div class="card">

<h2>⚙ System Management</h2>

<div class="actions">

<a href="manage-users.jsp" class="btn">
👥 Manage Users
</a>

<a href="manage-restaurants.jsp" class="btn">
🍽 Manage Restaurants
</a>

<a href="analytics.jsp" class="btn">
📊 View Analytics
</a>

<a href="view-orders.jsp" class="btn">
🧾 View Orders
</a>

<a href="manage-menu.jsp" class="btn">
🍔 Manage Menu
</a>

</div>

</div>

</div>

</body>

</html>