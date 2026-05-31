<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>BiteRush | Checkout</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{

    min-height:100vh;

    display:flex;

    justify-content:center;

    align-items:center;

    background:

    linear-gradient(
    rgba(0,0,0,0.88),
    rgba(0,0,0,0.88)
    ),

    url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?q=80&w=2070');

    background-size:cover;
    background-position:center;

    color:white;
}

.checkout-box{

    width:450px;

    background:rgba(255,255,255,0.08);

    backdrop-filter:blur(14px);

    padding:40px;

    border-radius:25px;

    box-shadow:0 0 25px rgba(255,94,98,0.4);
}

h1{

    text-align:center;

    margin-bottom:30px;

    color:#ffcc70;

    font-size:42px;
}

label{

    display:block;

    margin-top:18px;

    margin-bottom:8px;

    font-weight:bold;

    font-size:16px;
}

input,
select{

    width:100%;

    padding:14px;

    border:none;

    border-radius:12px;

    outline:none;

    font-size:15px;

    background:rgba(255,255,255,0.12);

    color:white;
}

input::placeholder{
    color:#ddd;
}

select option{
    color:black;
}

.payment-box{

    margin-top:20px;
}

.hidden{
    display:none;
}

.pay-btn{

    width:100%;

    margin-top:30px;

    padding:16px;

    border:none;

    border-radius:14px;

    background:#ff5e62;

    color:white;

    font-size:18px;

    font-weight:bold;

    cursor:pointer;

    transition:0.3s;
}

.pay-btn:hover{

    transform:translateY(-3px);

    background:#ff4348;
}

.upi-box{

    margin-top:15px;

    background:rgba(255,255,255,0.08);

    padding:18px;

    border-radius:15px;

    text-align:center;
}

.upi-link{

    display:inline-block;

    margin-top:10px;

    text-decoration:none;

    background:#00c853;

    color:white;

    padding:12px 20px;

    border-radius:12px;

    font-weight:bold;
}

</style>

<script>

function showPaymentFields()
{
    let payment =
    document.getElementById("payment").value;

    document.getElementById("cardFields")
    .style.display = "none";

    document.getElementById("upiFields")
    .style.display = "none";

    if(payment === "Card")
    {
        document.getElementById("cardFields")
        .style.display = "block";
    }

    else if(payment === "GPay")
    {
        document.getElementById("upiFields")
        .style.display = "block";
    }
}

</script>

</head>

<body>

<div class="checkout-box">

<h1>Checkout</h1>

<form action="checkout" method="post">

<label>

Delivery Address

</label>

<input type="text"
name="address"
value="#359 1st main further extension viveknagar"
required>

<label>

Payment Method

</label>

<select name="payment"
id="payment"
onchange="showPaymentFields()">

<option value="Card">

Card

</option>

<option value="Cash on Delivery">

Cash on Delivery

</option>

<option value="GPay">

GPay

</option>

</select>

<!-- CARD DETAILS -->

<div id="cardFields"
class="payment-box">

<label>

Card Number

</label>

<input type="text"
placeholder="XXXX XXXX XXXX XXXX">

<label>

Card Holder Name

</label>

<input type="text"
placeholder="Enter Name">

<label>

CVV

</label>

<input type="password"
placeholder="***">

<label>

Expiry Date

</label>

<input type="month">

</div>

<!-- UPI / GPAY -->

<div id="upiFields"
class="payment-box hidden">

<div class="upi-box">

<h3>

Pay Using GPay

</h3>

<p>

Click below to continue payment

</p>

<a href="https://pay.google.com/"

target="_blank"

class="upi-link">

Pay with GPay

</a>

</div>

</div>

<button type="submit"
class="pay-btn">

Place Order

</button>

</form>

</div>

<script>

showPaymentFields();

</script>

</body>

</html>