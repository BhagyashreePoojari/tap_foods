<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
Integer orderId = (Integer)session.getAttribute("lastOrderId");
String payment = (String)session.getAttribute("lastPayment");
Double amount = (Double)session.getAttribute("lastAmount");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Success</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:linear-gradient(135deg,#fff5f0,#ffe8dc);
    display:flex;
    justify-content:center;
    align-items:center;
    min-height:100vh;
    padding:20px;
}

.container{
    background:white;
    width:550px;
    max-width:100%;
    padding:40px;
    border-radius:20px;
    text-align:center;
    box-shadow:0 10px 30px rgba(0,0,0,.2);
    animation:popup .6s;
}

@keyframes popup{
    0%{
        transform:scale(.5);
        opacity:0;
    }
    100%{
        transform:scale(1);
        opacity:1;
    }
}

.success{
    font-size:90px;
    color:#28a745;
}

h1{
    margin-top:15px;
    color:#ff6b00;
    font-size:34px;
}

p{
    font-size:18px;
    margin-top:12px;
    color:#555;
}

.order-box{
    margin:30px 0;
    background:#fff3eb;
    padding:22px;
    border-radius:12px;
    line-height:34px;
    font-size:18px;
    text-align:left;
    color:#333;
    border:1px solid #ffd2b3;
}

.order-box b{
    color:#ff6b00;
}

.status{
    color:green;
    font-weight:bold;
}

.button-group{
    margin-top:25px;
    display:flex;
    justify-content:center;
    gap:15px;
    flex-wrap:wrap;
}

.btn{
    display:inline-block;
    padding:14px 28px;
    background:#ff6b00;
    color:white;
    text-decoration:none;
    border-radius:10px;
    font-size:18px;
    transition:.3s;
    font-weight:bold;
}

.btn:hover{
    background:#e65c00;
    transform:translateY(-3px);
}
</style>

</head>
<body>

<div class="container">

    <div class="success">✔</div>

    <h1>Order Placed Successfully!</h1>

    <p>Thank you for ordering with <b>FoodHub</b>.</p>

    <div class="order-box">
        <b>Order ID :</b> <%=orderId != null ? orderId : "-" %> <br>
        <b>Payment Method :</b> <%=payment != null ? payment : "-" %> <br>
        <b>Amount Paid :</b> ₹ <%=amount != null ? amount : 0 %> <br>
        <b>Order Status :</b> <span class="status">Confirmed</span> <br>
        <b>Estimated Delivery :</b> 25 - 30 Minutes
    </div>

    <div class="button-group">
        <a href="restaurant" class="btn">🏠 Back to Home</a>
        <a href="<%=request.getContextPath()%>/OrderHistoryServlet" class="btn">📜 My Orders</a>
    </div>

</div>

</body>
</html>