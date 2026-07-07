<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.food.model.Menu"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Restaurant Menu</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:#f4f4f4;
}

/* Heading */
h1{
    text-align:center;
    color:#ff6600;
    margin:25px 0;
    font-size:38px;
}

/* Container */
.container{
    width:95%;
    margin:0 auto 30px auto;
    display:grid;
    grid-template-columns:repeat(auto-fit, minmax(300px, 1fr));
    gap:25px;
    align-items:stretch;
}

/* Card */
.card{
    background:white;
    border-radius:12px;
    box-shadow:0px 4px 15px rgba(0,0,0,0.15);
    overflow:hidden;
    transition:0.3s;
    display:flex;
    flex-direction:column;
    height:100%;
    min-height:520px;
}

.card:hover{
    transform:translateY(-5px);
}

/* Image */
.card img{
    width:100%;
    height:220px;
    object-fit:cover;
    display:block;
}

/* Content */
.content{
    padding:15px;
    display:flex;
    flex-direction:column;
    flex-grow:1;
}

.content h2{
    margin:5px 0 10px 0;
    color:#333;
    font-size:28px;
    min-height:68px;   /* keeps title height same */
}

.content p{
    color:gray;
    font-size:15px;
    margin-bottom:10px;
    line-height:1.4;
}

.desc{
    min-height:45px;   /* keeps description area same */
}

.price{
    color:green;
    font-weight:bold;
    font-size:20px;
}

.rating{
    color:orange;
    font-weight:bold;
    font-size:17px;
}

.delivery{
    color:#555;
    font-size:16px;
    margin-bottom:15px;
}

/* Push button to bottom */
.cart-form{
    margin-top:auto;
}

/* Button */
button{
    width:100%;
    padding:12px;
    border:none;
    background:#ff6600;
    color:white;
    font-size:17px;
    font-weight:bold;
    cursor:pointer;
    border-radius:8px;
}

button:hover{
    background:#e65c00;
}

/* Empty message */
.empty-msg{
    text-align:center;
    color:gray;
    font-size:24px;
    margin-top:30px;
}
</style>

</head>

<body>

<h1>Restaurant Menu</h1>

<div class="container">

<%
List<Menu> menuList = (List<Menu>) request.getAttribute("menuList");

if(menuList != null && !menuList.isEmpty()){

    for(Menu menu : menuList){
%>

<div class="card">

    <img src="<%=menu.getImageUrl()%>?v=<%=System.currentTimeMillis()%>" 
         alt="<%=menu.getFoodName()%>">

    <div class="content">

        <h2><%=menu.getFoodName()%></h2>

        <p class="desc"><%=menu.getDescription()%></p>

        <p class="price">₹ <%=menu.getPrice()%></p>

        <p class="rating">⭐ <%=menu.getRating()%></p>

        <p class="delivery">🚚 <%=menu.getDeliveryTime()%></p>

        <form class="cart-form" action="<%=request.getContextPath()%>/AddToCartServlet" method="post">
            <input type="hidden" name="menuId" value="<%=menu.getMenuId()%>">
            <input type="hidden" name="foodName" value="<%=menu.getFoodName()%>">
            <input type="hidden" name="price" value="<%=menu.getPrice()%>">

            <button type="submit">🛒 Add to Cart</button>
        </form>

    </div>

</div>

<%
    }

} else {
%>

</div>
<p class="empty-msg">No menu items available 😔</p>

<%
}
%>

</body>
</html>