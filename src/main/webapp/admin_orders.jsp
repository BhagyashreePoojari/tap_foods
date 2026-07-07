<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.food.model.Order"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin - View Orders</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:#f5f5f5;
    padding:30px;
}

h2{
    text-align:center;
    color:#ff6600;
    margin-bottom:25px;
    font-size:34px;
}

table{
    width:100%;
    border-collapse:collapse;
    background:white;
    box-shadow:0 4px 15px rgba(0,0,0,0.15);
    border-radius:10px;
    overflow:hidden;
}

th{
    background:#ff6600;
    color:white;
    padding:14px;
    font-size:16px;
}

td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid #ddd;
    font-size:15px;
}

tr:hover{
    background:#fff7f0;
}

.back-btn{
    display:inline-block;
    margin-top:25px;
    padding:12px 24px;
    background:#ff6600;
    color:white;
    text-decoration:none;
    border-radius:8px;
    font-weight:bold;
}

.back-btn:hover{
    background:#e65c00;
}
</style>
</head>
<body>

<h2>📦 All Orders</h2>

<table>
    <tr>
        <th>Order ID</th>
        <th>User ID</th>
        <th>Customer Name</th>
        <th>Mobile</th>
        <th>Address</th>
        <th>City</th>
        <th>Pincode</th>
        <th>Payment</th>
        <th>Total Amount</th>
    </tr>

<%
List<Order> orderList = (List<Order>) request.getAttribute("orderList");

if(orderList != null && !orderList.isEmpty()){
    for(Order order : orderList){
%>
    <tr>
        <td><%= order.getOrderId() %></td>
        <td><%= order.getUserId() %></td>
        <td><%= order.getCustomerName() %></td>
        <td><%= order.getMobile() %></td>
        <td><%= order.getAddress() %></td>
        <td><%= order.getCity() %></td>
        <td><%= order.getPincode() %></td>
        <td><%= order.getPaymentMethod() %></td>
        <td>₹ <%= order.getTotalAmount() %></td>
    </tr>
<%
    }
} else {
%>
    <tr>
        <td colspan="9" style="color:gray; font-size:18px;">No orders found</td>
    </tr>
<%
}
%>

</table>

<br>
<a href="admin_dashboard.jsp" class="back-btn">⬅ Back to Dashboard</a>

</body>
</html>