<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="com.foodapp.models.Cart, com.foodapp.models.CartItem" %>

<!DOCTYPE html>

<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>Cart</title>

<link type="image/png"
rel="icon"
href="images/food app header logo.png">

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
    rgba(0,0,0,0.82),
    rgba(0,0,0,0.82)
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

    text-align:center;

    margin-bottom:35px;

    color:#ffd700;

    font-size:48px;

    text-shadow:0 0 15px rgba(255,215,0,0.5);
}

.cart-container{

    max-width:950px;

    margin:auto;

    background:rgba(255,255,255,0.08);

    backdrop-filter:blur(10px);

    padding:30px;

    border-radius:20px;

    box-shadow:0 8px 30px rgba(0,0,0,0.5);
}

.cart-row{

    display:flex;

    justify-content:space-between;

    align-items:center;

    gap:20px;

    padding:25px 0;

    border-bottom:1px solid rgba(255,255,255,0.15);
}

.cart-image img{

    width:130px;

    height:110px;

    object-fit:cover;

    border-radius:15px;

    border:3px solid #ffd700;
}

.cart-left{

    flex:1;
}

.item-name{

    font-size:28px;

    color:#ffd700;

    font-weight:bold;

    margin-bottom:10px;
}

.item-price,
.item-total{

    font-size:18px;

    color:#f1f1f1;

    margin:5px 0;
}

.cart-right{

    display:flex;

    flex-direction:column;

    align-items:center;

    gap:15px;
}

.qty-box{

    display:flex;

    align-items:center;

    gap:15px;
}

.qty-btn{

    width:40px;

    height:40px;

    border:none;

    border-radius:50%;

    background:#ffd700;

    color:black;

    font-size:22px;

    font-weight:bold;

    cursor:pointer;

    transition:0.3s;
}

.qty-btn:hover{

    background:white;

    transform:scale(1.1);
}

.qty-display{

    font-size:22px;

    font-weight:bold;

    color:white;
}

.remove-btn{

    background:#ff3b30;

    color:white;

    border:none;

    padding:10px 18px;

    border-radius:10px;

    cursor:pointer;

    font-weight:bold;

    transition:0.3s;
}

.remove-btn:hover{

    background:#ff5c5c;

    transform:scale(1.05);
}

.grand-total{

    margin-top:30px;

    display:flex;

    justify-content:space-between;

    font-size:30px;

    color:#ffd700;

    font-weight:bold;
}

.cart-actions{

    margin-top:35px;

    display:flex;

    gap:20px;

    justify-content:center;

    flex-wrap:wrap;
}

.action-btn{

    text-decoration:none;

    background:#ffd700;

    color:black;

    padding:15px 30px;

    border:none;

    border-radius:12px;

    font-size:18px;

    font-weight:bold;

    cursor:pointer;

    transition:0.3s;
}

.action-btn:hover{

    background:white;

    transform:translateY(-4px);
}

.proceed{

    background:#ff6f61;

    color:white;
}

.proceed:hover{

    background:#ff4c3f;
}

.empty-cart{

    text-align:center;

    padding:50px 20px;
}

.empty-cart h2{

    color:#ffd700;

    margin-bottom:15px;

    font-size:35px;
}

.empty-cart p{

    color:#f1f1f1;

    margin-bottom:25px;

    font-size:18px;
}

.back-btn{

    display:inline-block;

    margin-top:30px;

    text-decoration:none;

    background:#ffd700;

    color:black;

    padding:12px 25px;

    border-radius:10px;

    font-weight:bold;

    transition:0.3s;
}

.back-btn:hover{

    background:white;

    transform:scale(1.05);
}

</style>

</head>

<body>

<h1>🛒 Your Cart</h1>

<div class="cart-container">

<%

Cart cart = (Cart)session.getAttribute("cart");

Integer restaurantId =
(Integer)session.getAttribute("restaurantId");

if(cart != null && !cart.getItems().isEmpty())
{

for(CartItem item : cart.getItems().values())
{

%>

<div class="cart-row">

<div class="cart-image">

<img
src="<%= item.getImagePath() %>"
alt="<%= item.getName() %>">

</div>

<div class="cart-left">

<p class="item-name">

<%= item.getName() %>

</p>

<p class="item-price">

Price : ₹ <%= item.getPrice() %>

</p>

<p class="item-total">

Total : ₹ <%= item.getTotalprice() %>

</p>

</div>

<div class="cart-right">

<div class="qty-box">

<!-- MINUS -->

<form action="cart"
method="post">

<input type="hidden"
name="itemId"
value="<%= item.getItemId() %>">

<input type="hidden"
name="restaurantId"
value="<%= restaurantId %>">

<input type="hidden"
name="action"
value="update">

<input type="hidden"
name="quantity"
value="<%= item.getQuantity()-1 %>">

<button type="submit" class="qty-btn"

<% if(item.getQuantity()==1){ %>

disabled

<% } %>>

−

</button>

</form>

<span class="qty-display">

<%= item.getQuantity() %>

</span>

<!-- PLUS -->

<form action="cart"
method="post">

<input type="hidden"
name="itemId"
value="<%= item.getItemId() %>">

<input type="hidden"
name="restaurantId"
value="<%= restaurantId %>">

<input type="hidden"
name="action"
value="update">

<input type="hidden"
name="quantity"
value="<%= item.getQuantity()+1 %>">

<button type="submit" class="qty-btn">

+

</button>

</form>

</div>

<!-- REMOVE -->

<form action="cart"
method="post">

<input type="hidden"
name="itemId"
value="<%= item.getItemId() %>">

<input type="hidden"
name="restaurantId"
value="<%= restaurantId %>">

<input type="hidden"
name="action"
value="remove">

<button class="remove-btn">

Remove

</button>

</form>

</div>

</div>

<%
}
%>

<div class="grand-total">

<span>

Grand Total

</span>

<span>

₹ <%= cart.getGrandTotal() %>

</span>

</div>

<div class="cart-actions">

<a href="home"
class="action-btn">

Add More Items

</a>

<form action="checkout.jsp"
method="post">

<input type="submit"
value="Proceed to Checkout"
class="action-btn proceed">

</form>

</div>

<%
}
else
{
%>

<div class="empty-cart">

<h2>

🛒 Your Cart is Empty

</h2>

<p>

Add delicious food items to continue ordering.

</p>

<a href="home"
class="action-btn">

Add More Items

</a>

</div>

<%
}
%>

<a href="home"
class="back-btn">

⬅ Back to Home

</a>

</div>

</body>

</html>