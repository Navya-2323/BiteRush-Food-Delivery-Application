<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.foodapp.models.Restaurant, java.util.List" %>

<!DOCTYPE html>

<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<link type="image/png"
rel="icon"
href="images/food app header logo.png">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<title>Home Page</title>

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

    color:white;
}

/* NAVBAR */

.navbar{

    display:flex;
    justify-content:space-between;
    align-items:center;

   background:linear-gradient(to right,#000000,#111111);

border-bottom:2px solid #ffd54f;

    backdrop-filter:blur(10px);

    padding:14px 24px;

    color:white;

    border-radius:0 0 18px 18px;

    box-shadow:0 4px 15px rgba(0,0,0,0.3);

    flex-wrap:wrap;
}

.logo{

    font-size:38px;

    font-weight:bold;

    color:#ffd54f;
}

/* SEARCH */

.search-container{

    position:relative;

    margin:10px 20px;

    width:320px;
}

.search-bar{

    width:100%;

    padding:10px 42px 10px 15px;

    border-radius:30px;

    border:none;

    outline:none;

    font-size:15px;

   background:rgba(255,255,255,0.08);

border:1px solid rgba(255,213,79,0.25);

color:white;
}

.search-button{

    position:absolute;

    right:12px;

    top:50%;

    transform:translateY(-50%);

    background:none;

    border:none;

    cursor:pointer;
}

/* NAV BUTTONS */

.nav-buttons{

    display:flex;

    gap:12px;

    align-items:center;

    flex-wrap:wrap;
}
.nav-btn{

    display:flex;

    align-items:center;

    justify-content:center;

    gap:8px;

    background:#ffd54f;

    color:black;

    text-decoration:none;

    padding:10px 18px;

    border-radius:25px;

    font-weight:bold;

    transition:0.3s;
}

.nav-btn:hover{

    background:#ffca28;

    color:black;

    transform:translateY(-3px);
}
/* MAIN CONTAINER */

.container{

    padding:2rem;
}

/* CARD GRID */

.card-grid{

    display:flex;

    flex-wrap:wrap;

    gap:2rem;

    justify-content:center;
}

/* CARD */

.card{

    background:rgba(0,0,0,0.72);

border:1px solid rgba(255,255,255,0.06);

    backdrop-filter:blur(10px);

    width:300px;

    border-radius:18px;

    overflow:hidden;

    box-shadow:0 8px 25px rgba(0,0,0,0.4);

    transition:0.3s;

    cursor:pointer;
}

.card:hover{

    transform:translateY(-8px);

   box-shadow:0 12px 35px rgba(255,213,79,0.28);
}

.card img{

    width:100%;

    height:190px;

    object-fit:cover;
}

.card-content{

    padding:1rem;
}

.card h3{

    font-size:1.3rem;

    margin-bottom:0.5rem;

    color:#ffd700;
}

.card p{

    font-size:0.95rem;

    margin-bottom:0.5rem;

    color:white;
}

.card .meta{

    font-size:0.9rem;

    color:#f1f1f1;
}

/* EMPTY MESSAGE */

.empty-message{

    width:100%;

    text-align:center;

    padding:40px;

    color:white;
}

</style>

</head>

<body>

<!-- NAVBAR -->

<nav class="navbar">

    <div class="logo">
    BiteRush
</div>

    <!-- SEARCH -->

    <div class="search-container">

        <form action="SearchServlet"
        method="POST">

            <input type="text"
            name="searchQuery"
            placeholder="Search restaurants..."
            class="search-bar">

            <button type="submit"
            class="search-button">

                <i class="fa-solid fa-magnifying-glass"
                style="color:#ff6f61;"></i>

            </button>

        </form>

    </div>

    <!-- NAV BUTTONS -->

    <div class="nav-buttons">

<%

Object user = session.getAttribute("user");

if(user == null)
{

%>

        <a class="nav-btn"
        href="login.jsp">

            Sign In

            <i class="fa-solid fa-right-to-bracket"></i>

        </a>

<%
}
else
{
%>

        <a class="nav-btn"
        href="logout">

            Logout

            <i class="fa-solid fa-right-from-bracket"></i>

        </a>

<%
}
%>

        <a class="nav-btn"
        href="cart.jsp">

            <i class="fa-solid fa-cart-shopping"></i>

        </a>

<%
if(user != null)
{
%>

        <a class="nav-btn"
        href="my-orders.jsp">

            My Orders

        </a>

        <a class="nav-btn"
        href="manage-address.jsp">

            Address

        </a>

<%
}
%>

    </div>

</nav>

<!-- MAIN CONTAINER -->

<div class="container">

    <div class="card-grid">

<%

@SuppressWarnings("unchecked")

List<Restaurant> allRestaurants =
(List<Restaurant>) request.getAttribute("restaurants");

if(allRestaurants == null || allRestaurants.isEmpty())
{

%>

        <div class="empty-message">

            <h3>
                No restaurants found
            </h3>

            <p>
                Try a different search
            </p>

        </div>

<%
}
else
{
    for(Restaurant restaurant : allRestaurants)
    {
%>

        <!-- RESTAURANT CARD -->

        <div class="card"

        onclick="window.location='menu?restaurantId=<%= restaurant.getRestaurantid() %>'">

            <img
            src="<%= restaurant.getImagepath() %>"
            alt="restaurant image">

            <div class="card-content">

                <h3>

                    <%= restaurant.getName() %>

                </h3>

                <p>

                    <%= restaurant.getAddress() %>

                </p>

                <p class="meta">

                    <b>Cuisine:</b>

                    <%= restaurant.getCusinetype() %>

                </p>

                <p class="meta">

                    <b>ETA:</b>

                    <%= restaurant.getDeliverytime() %> mins

                    |

                    <b>Rating:</b>

                    <%= restaurant.getRating() %> ⭐

                </p>

            </div>

        </div>

<%
    }
}
%>

    </div>

</div>

</body>

</html>

