
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tap Food</title>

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
display:flex;
justify-content:space-between;
align-items:center;
padding:18px 70px;
background:#ff6b00;
position:sticky;
top:0;
}

.logo{
font-size:32px;
font-weight:bold;
color:white;
}

.nav-links{
display:flex;
list-style:none;
}

.nav-links li{
margin-left:35px;
}

.nav-links a{
text-decoration:none;
color:white;
font-size:18px;
font-weight:bold;
}

.nav-links a:hover{
color:yellow;
}

/* Hero */

.hero{

height:85vh;

background:
linear-gradient(rgba(0,0,0,.55),rgba(0,0,0,.55)),
url("Images/home.jpg");

background-size:cover;
background-position:center;

display:flex;
justify-content:center;
align-items:center;
flex-direction:column;

text-align:center;

color:white;

}

.hero h1{

font-size:60px;
margin-bottom:20px;

}

.hero p{

font-size:22px;
margin-bottom:30px;

}

.search-box{

width:500px;
display:flex;

}

.search-box input{

width:100%;
padding:15px;
font-size:18px;
border:none;
outline:none;
border-radius:8px 0 0 8px;

}

.search-box button{

padding:15px 30px;
border:none;
background:#ff6600;
color:white;
font-size:18px;
cursor:pointer;
border-radius:0 8px 8px 0;

}

.order-btn{

margin-top:30px;
padding:15px 40px;
background:#ff6600;
color:white;
text-decoration:none;
border-radius:8px;
font-size:22px;

}

.order-btn:hover{

background:#e65c00;

}

/* Categories */

.title{

text-align:center;
margin:50px;
font-size:35px;
color:#333;

}

.categories{

display:flex;
justify-content:center;
gap:40px;
margin-bottom:50px;

}

.cat{

background:white;
padding:20px;
border-radius:12px;
width:170px;
text-align:center;
box-shadow:0 2px 10px gray;
transition:.3s;

}

.cat:hover{

transform:scale(1.08);

}

.cat img{

width:120px;
height:120px;
border-radius:50%;
object-fit:cover;

}

.cat h3{

margin-top:15px;

}

/* Footer */

footer{

margin-top:50px;
background:#222;
color:white;
padding:25px;
text-align:center;

}

</style>

</head>

<body>

<nav class="navbar">

<div class="logo">
🍔 Tap Food
</div>

<ul class="nav-links">

<li><a href="index.jsp">Home</a></li>


<li><a href="<%=request.getContextPath()%>/restaurant">Restaurants</a></li>

<li><a href="login.jsp">Login</a></li>

<li><a href="register.jsp">Register</a></li>



</ul>


</nav>

<section class="hero">

<h1>Delicious Food Delivered Fast</h1>

<p>Order food from your favourite restaurants</p>

<a href="<%=request.getContextPath()%>/restaurant"
class="order-btn">
Order Now
</a>

</section>

<h2 class="title">Popular Categories</h2>

<div class="categories">

<div class="cat">

<img src="Images/Margherita Pizza.jpg">

<h3>Pizza</h3>

</div>

<div class="cat">

<img src="Images/Whopper Burger.jpg">

<h3>Burger</h3>

</div>

<div class="cat">

<img src="Images/Chicken Biryani.jpg">

<h3>Biryani</h3>

</div>


</div>

<footer>

<h3>© 2026 Tap Food | Online Food Delivery</h3>

<p>Fast Delivery | Best Restaurants | Fresh Food</p>

</footer>

</body>
</html>

