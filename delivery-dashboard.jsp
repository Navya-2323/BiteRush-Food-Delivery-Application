<%@ page import="java.util.*" %>
<%@ page import="com.foodapp.models.*" %>

<%
@SuppressWarnings("unchecked")
List<Order> orders =
(List<Order>) request.getAttribute("orders");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delivery Dashboard</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{

    font-family:Arial,sans-serif;

    background:
    linear-gradient(rgba(0,0,0,0.88),
    rgba(0,0,0,0.88)),
    url('images/login-bg.jpg');

    background-size:cover;

    background-position:center;

    color:white;

    min-height:100vh;

    padding:40px;
}

h1{

    color:#ffd000;

    margin-bottom:35px;

    text-align:center;

    font-size:42px;
}

.orders-container{

    display:grid;

    grid-template-columns:repeat(auto-fit,minmax(350px,1fr));

    gap:25px;
}

.order-card{

    background:rgba(255,255,255,0.08);

    padding:25px;

    border-radius:20px;

    backdrop-filter:blur(12px);

    box-shadow:0 0 20px rgba(255,208,0,0.15);
}

.order-card h2{

    color:#ffd000;

    margin-bottom:15px;
}

.order-card p{

    margin-bottom:10px;

    color:#f5f5f5;

    font-size:15px;
}

.btns{

    display:flex;

    gap:15px;

    margin-top:20px;
}

.accept-btn,
.reject-btn{

    padding:12px 20px;

    border:none;

    border-radius:12px;

    cursor:pointer;

    font-weight:bold;

    color:white;
}

.accept-btn{

    background:#00b894;
}

.reject-btn{

    background:#ff5252;
}

.accept-btn:hover,
.reject-btn:hover{

    transform:translateY(-2px);
}

.status{

    margin-top:15px;

    color:#ffd000;

    font-weight:bold;
}

/* TOP BAR */

.top-bar{

    display:flex;

    justify-content:space-between;

    align-items:center;

    margin-bottom:35px;
}

/* LOGOUT BUTTON */

.logout-btn{

    text-decoration:none;

    background:#ff5252;

    color:white;

    padding:12px 24px;

    border-radius:12px;

    font-weight:bold;

    transition:0.3s;
}

.logout-btn:hover{

    background:#ff2e2e;

    transform:translateY(-2px);
}

</style>
</head>

<body>

<div class="top-bar">

<h1>Delivery Agent Dashboard</h1>

<a href="logout" class="logout-btn">

Logout

</a>

</div>

<div class="orders-container">

<%
if(orders != null && !orders.isEmpty()) {

    for(Order order : orders) {
%>

<div class="order-card">

<h2>Order #<%= order.getOrderid() %></h2>

<p>
<b>Restaurant:</b>
<%= order.getRestaurantName() %>
</p>

<p>
<b>Customer:</b>
<%= order.getCustomerName() %>
</p>

<p>
<b>Food Item:</b>
<%= order.getItemName() %>
</p>

<p>
<b>Quantity:</b>
<%= order.getQuantity() %>
</p>

<p>
<b>Delivery Address:</b>
<%= order.getAddress() %>,
<%= order.getCity() %>
</p>

<p class="status">
Status:
<%= order.getStatus() %>
</p>

<form action="delivery-action" method="post">

<input type="hidden"
name="orderId"
value="<%= order.getOrderid() %>">

<div class="btns">

<button type="submit"
name="action"
value="accept"
class="accept-btn">

Accept

</button>

<button type="submit"
name="action"
value="reject"
class="reject-btn">

Reject

</button>

</div>

</form>

</div>

<%
    }
}
else {
%>

<h2>No Orders Found</h2>

<%
}
%>

</div>

</body>
</html>