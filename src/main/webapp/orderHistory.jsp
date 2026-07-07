<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="java.util.Map"%>
<%@ page import="com.food.model.Order"%>
<%@ page import="com.food.model.OrderItem"%>

<%
List<Order> orders = (List<Order>) request.getAttribute("orders");
Map<Integer, List<OrderItem>> orderItemsMap =
        (Map<Integer, List<OrderItem>>) request.getAttribute("orderItemsMap");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Orders</title>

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
    padding:20px;
    text-align:center;
    font-size:32px;
    font-weight:bold;
}
.container{
    width:85%;
    margin:30px auto;
}
.card{
    background:white;
    padding:25px;
    margin-bottom:25px;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,.15);
    transition:.3s;
}
.card:hover{
    transform:translateY(-5px);
}
.title{
    font-size:28px;
    font-weight:bold;
    color:#ff6b00;
    margin-bottom:15px;
}
.info{
    font-size:20px;
    line-height:38px;
    color:#444;
}
.status{
    display:inline-block;
    padding:8px 18px;
    background:#28a745;
    color:white;
    border-radius:20px;
    font-weight:bold;
    margin-top:12px;
}
.btn{
    display:inline-block;
    margin-top:20px;
    padding:12px 25px;
    background:#ff6b00;
    color:white;
    text-decoration:none;
    border-radius:8px;
    font-weight:bold;
}
.btn:hover{
    background:#e65c00;
}
.empty{
    text-align:center;
    font-size:25px;
    margin-top:80px;
    color:gray;
}
.items-box{
    margin-top:20px;
    padding:15px;
    background:#fff7f0;
    border-radius:12px;
    border:1px solid #ffd2b3;
}
.items-title{
    font-size:22px;
    font-weight:bold;
    color:#ff6b00;
    margin-bottom:12px;
}
.item-row{
    display:flex;
    justify-content:space-between;
    padding:10px 0;
    border-bottom:1px solid #ddd;
    font-size:18px;
    color:#333;
}
.item-row:last-child{
    border-bottom:none;
}
.item-left{
    width:45%;
}
.item-mid{
    width:20%;
    text-align:center;
}
.item-right{
    width:20%;
    text-align:right;
}
.home-btn{
    text-align:center;
    margin-top:30px;
}
</style>

</head>
<body>

<div class="header">📜 My Orders</div>

<div class="container">

<%
if (orders == null || orders.isEmpty()) {
%>

    <div class="empty">
        No Orders Found 😔
        <br><br>
        <a href="restaurant" class="btn">Order Now</a>
    </div>

<%
} else {
    for (Order order : orders) {
%>

    <div class="card">

        <div class="title">
            Order ID : <%=order.getOrderId()%>
        </div>

        <div class="info">
            👤 Customer : <%=order.getCustomerName()%><br>
            💳 Payment : <%=order.getPaymentMethod()%><br>
            💰 Amount : ₹ <%=order.getTotalAmount()%><br>
            📅 Date : <%=order.getOrderDate()%><br>
            📍 City : <%=order.getCity()%><br>

            <span class="status">Confirmed</span>
        </div>

        <div class="items-box">
            <div class="items-title">🍽 Ordered Items</div>

            <%
            List<OrderItem> items = orderItemsMap.get(order.getOrderId());

            if (items != null && !items.isEmpty()) {
                for (OrderItem item : items) {
            %>

                <div class="item-row">
                    <div class="item-left"><%=item.getFoodName()%></div>
                    <div class="item-mid">Qty: <%=item.getQuantity()%></div>
                    <div class="item-right">₹ <%=item.getTotalPrice()%></div>
                </div>

            <%
                }
            } else {
            %>

                <div class="item-row">
                    <div>No items found for this order.</div>
                </div>

            <%
            }
            %>
        </div>

        <a href="<%=request.getContextPath()%>/OrderDetailsServlet?orderId=<%=order.getOrderId()%>" class="btn">
            👁 View Details
        </a>

    </div>

<%
    }
}
%>

<div class="home-btn">
    <a href="restaurant" class="btn">🏠 Back To Home</a>
</div>

</div>

</body>
</html>