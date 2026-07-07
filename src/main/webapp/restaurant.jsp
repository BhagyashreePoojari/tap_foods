<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List,com.food.model.Restaurant,java.net.URLEncoder" %>

<%
List<Restaurant> allRestaurants =
        (List<Restaurant>) request.getAttribute("allRestaurants");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodHub - Restaurants</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:#f5f5f5;
}

/* Navbar */
.navbar{
    background:#fc8019;
    padding:15px 50px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.logo{
    font-size:32px;
    font-weight:bold;
    color:white;
}

.nav-links{
    list-style:none;
    display:flex;
    align-items:center;
}

.nav-links li{
    margin-left:25px;
}

.nav-links a{
    text-decoration:none;
    color:white;
    font-size:18px;
    font-weight:bold;
}

.nav-links a:hover{
    color:black;
}

/* Hero Section */
.hero{
    background:url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1600&q=80') center/cover;
    height:300px;
    display:flex;
    flex-direction:column;
    justify-content:center;
    align-items:center;
    color:white;
    position:relative;
}

.hero::before{
    content:"";
    position:absolute;
    top:0;
    left:0;
    width:100%;
    height:100%;
    background:rgba(0,0,0,0.35);
}

.hero h1,
.hero p{
    position:relative;
    z-index:2;
}

.hero h1{
    font-size:50px;
}

.hero p{
    font-size:22px;
    margin-top:10px;
}

/* Heading */
.heading{
    text-align:center;
    margin:25px;
    color:#333;
    font-size:36px;
}

/* Restaurant Cards */
.restaurant-container{
    width:95%;
    margin:20px auto 40px;
    display:grid;
    grid-template-columns:repeat(auto-fill,minmax(320px,1fr));
    gap:25px;
}

.card{
    background:white;
    border-radius:15px;
    overflow:hidden;
    box-shadow:0 4px 15px rgba(0,0,0,0.15);
    transition:0.3s;
    display:flex;
    flex-direction:column;
}

.card:hover{
    transform:translateY(-5px);
}

.card img{
    width:100%;
    height:220px;
    object-fit:cover;
    object-position:center;
    display:block;
}

.card-body{
    padding:15px;
    flex-grow:1;
}

.restaurant-name{
    font-size:28px;
    font-weight:bold;
    margin-bottom:10px;
    color:#222;
}

.rating{
    background:#16a34a;
    color:white;
    padding:5px 10px;
    border-radius:6px;
    display:inline-block;
    font-weight:bold;
    margin-bottom:10px;
}

.cuisine{
    color:#ff6600;
    font-weight:bold;
    margin-top:10px;
}

.location{
    color:#666;
    margin-top:8px;
}

.description{
    color:#444;
    margin-top:8px;
    line-height:1.5;
}

.delivery{
    color:#ff6600;
    font-weight:bold;
    margin-top:10px;
}

.status{
    color:green;
    font-weight:bold;
    margin-top:8px;
}

.address{
    color:#666;
    margin-top:8px;
}

.view-btn{
    display:inline-block;
    margin-top:15px;
    padding:12px 24px;
    background:#ff6b00;
    color:#fff;
    text-decoration:none;
    font-size:16px;
    font-weight:600;
    border-radius:30px;
    transition:0.3s;
    box-shadow:0 5px 12px rgba(255,107,0,0.3);
}

.view-btn:hover{
    background:#e65c00;
    transform:translateY(-2px);
    box-shadow:0 8px 18px rgba(255,107,0,0.4);
}

.empty{
    width:100%;
    text-align:center;
    color:gray;
    font-size:26px;
    margin-top:40px;
}
</style>

</head>

<body>

<nav class="navbar">

    <div class="logo">FoodHub</div>

    <ul class="nav-links">
        <li><a href="<%=request.getContextPath()%>/OrderHistoryServlet">My Orders</a></li>
        <li><a href="cart.jsp">Cart</a></li>
        <li><a href="<%=request.getContextPath()%>/ProfileServlet">Profile</a></li>
        <li><a href="<%=request.getContextPath()%>/LogoutServlet">Logout</a></li>
    </ul>

</nav>

<div class="hero">
    <h1>Order Food Online</h1>
    <p>Discover Best Restaurants Near You</p>
</div>

<h2 class="heading">Popular Restaurants</h2>

<div class="restaurant-container">

<%
if(allRestaurants != null && !allRestaurants.isEmpty()){
    for(Restaurant restaurant : allRestaurants){
%>

<div class="card">
   <img src="<%=restaurant.getImagePath()%>?v=<%=System.currentTimeMillis()%>" alt="Restaurant">

    <div class="card-body">

        <h3 class="restaurant-name">
            <%= restaurant.getRestaurantName() %>
        </h3>

        <div class="rating">
            ⭐ <%= restaurant.getRating() %>
        </div>

        <div class="cuisine">
            🍽 <%= restaurant.getCuisineType() %>
        </div>

        <div class="location">
            📍 <%= restaurant.getLocation() %>
        </div>

        <div class="description">
            <%= restaurant.getDescription() %>
        </div>

        <div class="delivery">
            🚴 <%= restaurant.getDeliveryTime() %> mins
        </div>

        <div class="status">
            ✅ <%= restaurant.getStatus() %>
        </div>

        <div class="address">
            🏠 <%= restaurant.getAddress() %>
        </div>

        <a href="<%=request.getContextPath()%>/MenuServlet?restaurantName=<%= URLEncoder.encode(restaurant.getRestaurantName(), "UTF-8") %>" class="view-btn">
            🍽 View Menu
        </a>
    </div>
</div>

<%
    }
}else{
%>

<div class="empty">
    No restaurants available 😔
</div>

<%
}
%>

</div>

</body>
</html>