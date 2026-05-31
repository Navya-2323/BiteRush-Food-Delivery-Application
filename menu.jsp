<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.foodapp.models.Menu, java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <link type="image/png" rel="icon" href="images/food app header logo.png">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <title>Menu Page</title>
  <style>
    *{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

/* BODY */

body{

    background:
    linear-gradient(
    rgba(0,0,0,0.85),
    rgba(0,0,0,0.85)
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

    padding:14px 24px;

    border-radius:0 0 18px 18px;

    box-shadow:0 4px 15px rgba(0,0,0,0.4);

    flex-wrap:wrap;
}

.logo{

    font-size:38px;

    font-weight:bold;

    color:#ffd54f;
}


/* NAV BUTTONS */

.nav-buttons{

    display:flex;

    gap:12px;

    align-items:center;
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

    border:none;

    cursor:pointer;

    transition:0.3s;
}

.nav-btn:hover{

    background:#ffca28;

    transform:translateY(-3px);
}

.fa-right-to-bracket{

    font-size:18px;
}

.fa-cart-shopping{

    font-size:18px;
}


/* MENU CONTAINER */

.menu-container{

    padding:2rem;

    max-width:1300px;

    margin:auto;
}


/* GRID */

.menu-grid{

    display:flex;

    flex-wrap:wrap;

    gap:2rem;

    justify-content:center;
}


/* CARD */

.menu-card{

    background:rgba(0,0,0,0.72);

    border:1px solid rgba(255,255,255,0.08);

    backdrop-filter:blur(10px);

    width:300px;

    border-radius:18px;

    overflow:hidden;

    box-shadow:0 8px 25px rgba(0,0,0,0.4);

    transition:0.3s;
}

.menu-card:hover{

    transform:translateY(-8px);

    box-shadow:0 12px 35px rgba(255,213,79,0.28);
}


/* IMAGE */

.menu-card img{

    width:100%;

    height:200px;

    object-fit:cover;
}


/* CONTENT */

.menu-card-content{

    padding:1rem;
}

.menu-card h3{

    font-size:1.3rem;

    margin-bottom:0.5rem;

    color:#ffd54f;
}

.menu-card p{

    font-size:0.95rem;

    margin-bottom:0.5rem;

    color:#f1f1f1;
}


/* PRICE */

.price{

    font-weight:bold;

    color:#ffca28;

    font-size:1.1rem;
}


/* RATING */

.rating{

    font-size:0.9rem;

    background:#1f1f1f;

    display:inline-block;

    padding:6px 12px;

    border-radius:20px;

    color:#ffd54f;

    margin-top:6px;
}


/* BUTTON */

.button-container{

    display:flex;

    justify-content:center;

    margin-top:18px;
}

.add-btn{

    background:#ffd54f;

    color:black;

    border:none;

    padding:10px 20px;

    border-radius:25px;

    font-size:15px;

    font-weight:bold;

    cursor:pointer;

    transition:0.3s;
}

.add-btn:hover{

    background:#ffca28;

    transform:scale(1.05);
}


/* EMPTY MESSAGE */

h2{

    color:white;
}
 
  </style>
</head>
<body>

<nav class="navbar">
  <div class="logo">BiteRush</div>
  <div class="nav-buttons">
    <button class="nav-btn">Sign In <i class="fa-solid fa-right-to-bracket"></i></button>
    <button class="nav-btn"><i class="fa-solid fa-cart-shopping"></i></button>
  </div>
</nav>

  <div class="menu-container">
    <div class="menu-grid">
      
      <!-- Menu Card -->
      <%
      @SuppressWarnings("unchecked")
      List<Menu> menuByRestaurantId =(List<Menu>) request.getAttribute("menuByRestaurantId");
      
      if(menuByRestaurantId != null && !menuByRestaurantId.isEmpty())
      {
      for(Menu menu : menuByRestaurantId)
      { %>
      	
      	<div class="menu-card">
	        <img src="<%= menu.getImagepath() %>" alt="menu image">
	        <div class="menu-card-content">
	          <h3><%= menu.getItemname() %></h3>
	          <p class="price">₹ <%= menu.getPrice() %></p>
	          <p><%= menu.getDescription() %></p>
	          <span class="rating">⭐ <%= menu.getRatings() %></span>
	          <form action="cart?restaurantId=<%= menu.getRestaurantid() %>">
	            	<input type="hidden" name="menuId" value="<%= menu.getMenuid() %>">
	            	<input type="hidden" name="quantity" value="1">
	            	<input type="hidden" name="restaurantId" value="<%= menu.getRestaurantid() %>">
	            	<input type="hidden" name="action" value="add">
		            <div class="button-container">
		              <input type="submit" class="add-btn" value="Add Item">
		            </div>
	          </form>
        	</div>
      	</div>
    	  
    <%
    }
}
else
{
%>

<h2 style="text-align:center; margin-top:50px;">
No Menu Items Found
</h2>

<%
}
%>

    </div>
  </div>

</body>
</html>

