<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.food.model.OrderItem"%>

<%
List<OrderItem> orderItems = (List<OrderItem>) request.getAttribute("orderItems");
Integer orderId = (Integer) request.getAttribute("orderId");

double grandTotal = 0;
if(orderItems != null){
    for(OrderItem item : orderItems){
        grandTotal += item.getTotalPrice();
    }
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Details</title>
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
.header{
    background:#ff6b00;
    color:white;
    text-align:center;
    padding:20px;
    font-size:32px;
    font-weight:bold;
}
.container{
    width:85%;
    margin:30px auto;
}
.order-box{
    background:white;
    border-radius:15px;
    box-shadow:0 4px 15px rgba(0,0,0,.15);
    padding:25px;
}
.order-title{
    font-size:28px;
    color:#ff6b00;
    font-weight:bold;
    margin-bottom:20px;
}
.table{
    width:100%;
    border-collapse:collapse;
    margin-top:15px;
}
.table th{
    background:#ff6b00;
    color:white;
    padding:14px;
    font-size:18px;
}
.table td{
    padding:14px;
    text-align:center;
    border-bottom:1px solid #ddd;
    font-size:17px;
}
.total-box{
    margin-top:25px;
    text-align:right;
    font-size:24px;
    font-weight:bold;
    color:green;
}
.btn-area{
    margin-top:30px;
    text-align:center;
}
.btn{
    display:inline-block;
    text-decoration:none;
    background:#ff6b00;
    color:white;
    padding:12px 24px;
    border-radius:8px;
    font-size:18px;
    font-weight:bold;
    margin:0 10px;
}
.empty{
    text-align:center;
    font-size:24px;
    color:gray;
    margin-top:50px;
}
</style>
</head>
<body>

<div class="header">📦 Order Details</div>

<div class="container">
<div class="order-box">

    <div class="order-title">
        Order ID : <%= orderId %>
    </div>

<%
if(orderItems == null || orderItems.isEmpty()){
%>

    <div class="empty">No items found for this order 😔</div>

<%
}else{
%>

    <table class="table">
        <tr>
            <th>Food Name</th>
            <th>Price</th>
            <th>Quantity</th>
            <th>Total</th>
        </tr>

<%
for(OrderItem item : orderItems){
%>
        <tr>
            <td><%= item.getFoodName() %></td>
            <td>₹ <%= item.getPrice() %></td>
            <td><%= item.getQuantity() %></td>
            <td>₹ <%= item.getTotalPrice() %></td>
        </tr>
<%
}
%>
    </table>

    <div class="total-box">
        Grand Total : ₹ <%= grandTotal %>
    </div>

<%
}
%>

    <div class="btn-area">
        <a href="<%=request.getContextPath()%>/OrderHistoryServlet" class="btn">📜 Back to My Orders</a>
        <a href="<%=request.getContextPath()%>/restaurant" class="btn">🏠 Home</a>
    </div>

</div>
</div>

</body>
</html>