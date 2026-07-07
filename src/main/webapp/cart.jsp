<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.food.model.Cart"%>

<%
List<Cart> cart = (List<Cart>)session.getAttribute("cart");

double subtotal = 0;

if(cart != null){
    for(Cart item : cart){
        subtotal += item.getTotalPrice();
    }
}

double deliveryFee = (cart == null || cart.isEmpty()) ? 0 : 40;
double gst = (cart == null || cart.isEmpty()) ? 0 : 20;
double grandTotal = subtotal + deliveryFee + gst;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Cart</title>

<style>
body{
    margin:0;
    padding:0;
    font-family:Arial,sans-serif;
    background:#f5f5f5;
}

.container{
    width:85%;
    margin:30px auto;
}

h1{
    text-align:center;
    color:#fc8019;
    margin-bottom:30px;
    font-size:38px;
}

.cart-card{
    background:white;
    border-radius:15px;
    padding:20px;
    margin-bottom:20px;
    box-shadow:0 4px 15px rgba(0,0,0,.15);
}

.food-name{
    font-size:26px;
    font-weight:bold;
    color:#333;
    margin-bottom:10px;
}

.details{
    font-size:18px;
    color:#555;
    line-height:32px;
}

.qty-box{
    display:flex;
    align-items:center;
    gap:10px;
    margin-top:12px;
}

.qty-btn{
    background:#fc8019;
    color:white;
    border:none;
    width:35px;
    height:35px;
    border-radius:50%;
    font-size:20px;
    cursor:pointer;
    font-weight:bold;
}

.qty-btn:hover{
    background:#e67300;
}

.qty-value{
    font-size:20px;
    font-weight:bold;
    min-width:30px;
    text-align:center;
}

.remove-btn{
    margin-top:15px;
    background:#ff4d4d;
    color:white;
    border:none;
    padding:10px 20px;
    border-radius:8px;
    cursor:pointer;
    font-size:16px;
}

.remove-btn:hover{
    background:#d93636;
}

.summary{
    background:white;
    padding:25px;
    border-radius:15px;
    box-shadow:0 4px 15px rgba(0,0,0,.15);
    margin-top:30px;
}

.summary h2{
    color:#fc8019;
    margin-bottom:15px;
}

.summary p{
    font-size:20px;
    margin:12px 0;
}

.total{
    color:green;
    font-size:30px;
    font-weight:bold;
}

.button-area{
    display:flex;
    justify-content:space-between;
    margin-top:25px;
}

.btn{
    text-decoration:none;
    background:#fc8019;
    color:white;
    padding:15px 30px;
    border-radius:8px;
    font-size:18px;
    font-weight:bold;
}

.btn:hover{
    background:#e67300;
}

.empty{
    text-align:center;
    font-size:24px;
    color:gray;
    margin-top:100px;
}
</style>
</head>
<body>

<div class="container">

<h1>🛒 My Cart</h1>

<%
if(cart == null || cart.isEmpty()){
%>

<div class="empty">
    <h2>Your Cart is Empty 😔</h2>
    <br>
    <a href="<%=request.getContextPath()%>/restaurant" class="btn">🛍 Start Shopping</a>
</div>

<%
}else{
    for(Cart item : cart){
%>

<div class="cart-card">

    <div class="food-name">🍔 <%=item.getFoodName()%></div>

    <div class="details">
        Price : ₹ <%=item.getPrice()%><br>
        Item Total : ₹ <%=item.getTotalPrice()%>
    </div>

    <div class="qty-box">

        <!-- Decrease -->
        <form action="<%=request.getContextPath()%>/UpdateCartServlet" method="post" style="display:inline;">
            <input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
            <input type="hidden" name="action" value="decrease">
            <button class="qty-btn">-</button>
        </form>

        <div class="qty-value"><%=item.getQuantity()%></div>

        <!-- Increase -->
        <form action="<%=request.getContextPath()%>/UpdateCartServlet" method="post" style="display:inline;">
            <input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
            <input type="hidden" name="action" value="increase">
            <button class="qty-btn">+</button>
        </form>

    </div>

    <!-- Remove -->
    <form action="<%=request.getContextPath()%>/RemoveCartServlet" method="post">
        <input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
        <button class="remove-btn">❌ Remove</button>
    </form>

</div>

<%
    }
%>

<div class="summary">

    <h2>🧾 Order Summary</h2>

    <p>Subtotal : ₹ <%=subtotal%></p>
    <p>Delivery Fee : ₹ <%=deliveryFee%></p>
    <p>GST : ₹ <%=gst%></p>

    <hr>

    <p class="total">Grand Total : ₹ <%=grandTotal%></p>

    <div class="button-area">
        <a href="<%=request.getContextPath()%>/restaurant" class="btn">🛍 Continue Shopping</a>
        <a href="checkout.jsp" class="btn">🧾 Proceed to Checkout</a>
    </div>

</div>

<%
}
%>

</div>

</body>
</html>