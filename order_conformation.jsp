<%@page import="com.foodapp.models.Order"%>
<%@page import="java.sql.*"%>
<%@page import="com.foodapp.util.DBConnection"%>

<%
Connection con = DBConnection.getConnection();

/* GET SESSION VALUES */
Order order =
(Order)session.getAttribute("order");

Integer restaurantId = null;
Integer userId = null;

if(order != null)
{
    restaurantId =
    order.getRestaurantid();

    userId =
    order.getUserid();
}

String restaurantAddress = "";
String customerAddress = "";
String deliveryTime = "";

/* FETCH DETAILS */

if(restaurantId != null && userId != null)
{
    /* RESTAURANT DETAILS */

    PreparedStatement ps1 =
    con.prepareStatement(
    "SELECT address,deliverytime FROM restaurant WHERE restaurantid=?");

    ps1.setInt(1, restaurantId);

    ResultSet rs1 = ps1.executeQuery();

    if(rs1.next())
    {
        restaurantAddress =
        rs1.getString("address");

        deliveryTime =
        rs1.getString("deliverytime");
    }

    /* CUSTOMER ADDRESS */

    PreparedStatement ps2 =
    con.prepareStatement(
    "SELECT address,city FROM address WHERE userid=?");

    ps2.setInt(1, userId);

    ResultSet rs2 = ps2.executeQuery();

    if(rs2.next())
    {
        customerAddress =
        rs2.getString("address")
        + ", " +
        rs2.getString("city");
    }
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>BiteRush | Order Confirmed</title>
<link type="image/png"
rel="icon"
href="images/food app header logo.png">
<!-- LEAFLET CSS -->
<link rel="stylesheet"
href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>
<!-- LEAFLET JS -->
<script
src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js">
</script>
<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}
body{
    min-height:100vh;
    overflow-y:auto;
    overflow-x:hidden;
    display:flex;
    justify-content:center;
    align-items:center;
    position:relative;
    background:
    linear-gradient(
    rgba(0,0,0,0.88),
    rgba(0,0,0,0.88)
    ),
    url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?q=80&w=2070');
    background-size:cover;
    background-attachment:fixed;
    color:white;
}
/* MAIN CARD */
.confirmation-container{
    width:720px;
    background:rgba(255,255,255,0.08);
    backdrop-filter:blur(14px);
    padding:45px;
    border-radius:25px;
    text-align:center;
    box-shadow:0 0 30px rgba(255,94,98,0.4);
    z-index:2;
}
.confirmation-container h1{
    font-size:52px;
    color:#ffcc70;
    margin-bottom:20px;
}
.confirmation-container p{
    font-size:21px;
    color:#f5f5f5;
    line-height:1.8;
    margin-bottom:8px;
}
.brand{
    color:#ff5e62;
    font-weight:bold;
}
/* DELIVERY DETAILS */
.delivery-box{
    margin-top:18px;
    background:rgba(255,255,255,0.08);
    padding:18px;
    border-radius:15px;
    text-align:left;
}
.delivery-box h3{
    color:#ffcc70;
    margin-bottom:12px;
}
.delivery-box p{
    font-size:16px;
    margin-bottom:8px;
}
/* MAP */
.map-container{
    margin-top:25px;
    border-radius:18px;
    overflow:hidden;
    border:3px solid rgba(255,255,255,0.15);
}
#map{
    width:100%;
    height:200px;
}
/* BUTTONS */
.btn-container{
    margin-top:20px;
    display:flex;
    justify-content:center;
    gap:20px;
}
.home-btn,
.logout-btn{
    text-decoration:none;
    padding:15px 28px;
    border-radius:14px;
    font-weight:bold;
    font-size:17px;
    transition:0.3s;
    color:white;
}
.home-btn{
    background:#ff5e62;
}
.logout-btn{
    background:#222;
}
.home-btn:hover,
.logout-btn:hover{
    transform:translateY(-3px);
}
/* DELIVERY BIKE */
.moving-image-container{
    position:fixed;
    bottom:70px;
    width:100%;
    height:180px;
    pointer-events:none;
}
.moving-image{
    position:absolute;
    left:-300px;
    width:240px;
    animation:slideRight 10s linear infinite;
}
@keyframes slideRight{
    0%{
        left:-300px;
    }
    100%{
        left:100%;
    }
}
</style>

</head>

<body>

<div class="confirmation-container">

<h1>

Order Confirmed!

</h1>

<p>

Your order has been placed successfully using

<span class="brand">

BiteRush

</span>

</p>

<p>

Cravings Delivered Fast.

</p>

<p>

Your food is being prepared and will arrive shortly.

</p>

<div class="delivery-box">

<h3>Delivery Details</h3>

<p>
<b>Restaurant:</b>
<%= restaurantAddress %>
</p>

<p>
<b>Delivery Address:</b>
<%= customerAddress %>
</p>

<p>
<b>Estimated Delivery Time:</b>
<%= deliveryTime %>
</p>

</div>

<!-- MAP -->

<div class="map-container">

<div id="map"></div>

</div>

<!-- BUTTONS -->

<div class="btn-container">

<a href="home"
class="home-btn">

Go To Home

</a>

<a href="logout"
class="logout-btn">

Logout

</a>

</div>

</div>

<!-- DELIVERY BIKE -->

<div class="moving-image-container">

<img src="images/delivery-man.png"

alt="Delivery Boy"

class="moving-image">

</div>

<!-- ROAD -->

<div class="road"></div>

<!-- MAP SCRIPT -->

<script>

/* SAMPLE COORDINATES */

var restaurantLat = 12.9716;
var restaurantLng = 77.5946;

var customerLat = 12.8500;
var customerLng = 77.6650;

/* CREATE MAP */

var map = L.map('map').setView(
[
(restaurantLat + customerLat)/2,
(restaurantLng + customerLng)/2
],
12
);

/* OPEN STREET MAP */

L.tileLayer(
'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
{
    attribution:'© OpenStreetMap'
}
).addTo(map);

/* RESTAURANT MARKER */

L.marker(
[restaurantLat, restaurantLng]
)

.addTo(map)

.bindPopup(
"Restaurant Location"
)

.openPopup();

/* CUSTOMER MARKER */

L.marker(
[customerLat, customerLng]
)

.addTo(map)

.bindPopup(
"Delivery Address"
);

/* ROUTE LINE */

var route = L.polyline(
[
    [restaurantLat, restaurantLng],
    [customerLat, customerLng]
],
{
	color:'#ff5e62',
    weight:8
}
).addTo(map);

/* AUTO FIT */

map.fitBounds(route.getBounds());

</script>

</body>

</html>