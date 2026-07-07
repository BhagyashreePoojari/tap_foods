<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.food.model.User" %>

<%
User user = (User) request.getAttribute("user");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Profile</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:linear-gradient(135deg,#fff5f0,#ffe8dc);
    min-height:100vh;
}

.header{
    background:#ff6b00;
    color:white;
    text-align:center;
    padding:22px;
    font-size:34px;
    font-weight:bold;
    box-shadow:0 3px 10px rgba(0,0,0,.15);
}

.container{
    width:70%;
    max-width:850px;
    margin:40px auto;
    background:white;
    border-radius:20px;
    box-shadow:0 8px 25px rgba(0,0,0,.15);
    padding:35px;
}

.profile-top{
    text-align:center;
    margin-bottom:30px;
}

.avatar{
    width:110px;
    height:110px;
    border-radius:50%;
    background:#ff6b00;
    color:white;
    display:flex;
    justify-content:center;
    align-items:center;
    font-size:42px;
    font-weight:bold;
    margin:0 auto 15px;
    box-shadow:0 4px 12px rgba(255,107,0,.35);
}

.profile-top h2{
    color:#333;
    font-size:30px;
    margin-bottom:8px;
}

.profile-top p{
    color:#777;
    font-size:17px;
}

.info-grid{
    display:grid;
    grid-template-columns:1fr 1fr;
    gap:20px;
    margin-top:20px;
}

.info-box{
    background:#fff7f0;
    border:1px solid #ffd2b3;
    border-radius:12px;
    padding:18px;
}

.label{
    color:#ff6b00;
    font-size:15px;
    font-weight:bold;
    margin-bottom:8px;
}

.value{
    color:#333;
    font-size:19px;
    word-wrap:break-word;
}

.full{
    grid-column:1 / -1;
}

.btn-group{
    margin-top:35px;
    display:flex;
    justify-content:center;
    gap:18px;
    flex-wrap:wrap;
}

.btn{
    text-decoration:none;
    background:#ff6b00;
    color:white;
    padding:14px 28px;
    border-radius:10px;
    font-size:18px;
    font-weight:bold;
    transition:.3s;
}

.btn:hover{
    background:#e65c00;
    transform:translateY(-2px);
}
</style>
</head>
<body>

<div class="header">👤 My Profile</div>

<div class="container">

    <div class="profile-top">
        <div class="avatar">
            <%= user != null && user.getName() != null && !user.getName().isEmpty()
                ? user.getName().substring(0,1).toUpperCase()
                : "U" %>
        </div>

        <h2><%= user != null ? user.getName() : "User" %></h2>
        <p><%= user != null ? user.getEmail() : "-" %></p>
    </div>

    <div class="info-grid">

        <div class="info-box">
            <div class="label">User ID</div>
            <div class="value"><%= user != null ? user.getUserId() : "-" %></div>
        </div>

        <div class="info-box">
            <div class="label">Mobile</div>
            <div class="value"><%= user != null ? user.getMobile() : "-" %></div>
        </div>

        <div class="info-box full">
            <div class="label">Address</div>
            <div class="value"><%= user != null ? user.getAddress() : "-" %></div>
        </div>

        <div class="info-box">
            <div class="label">City</div>
            <div class="value"><%= user != null ? user.getCity() : "-" %></div>
        </div>

        <div class="info-box">
            <div class="label">Pincode</div>
            <div class="value"><%= user != null ? user.getPincode() : "-" %></div>
        </div>

    </div>

    <div class="btn-group">
        <a href="<%=request.getContextPath()%>/restaurant" class="btn">🏠 Back to Home</a>
        <a href="<%=request.getContextPath()%>/OrderHistoryServlet" class="btn">📜 My Orders</a>
        <a href="<%=request.getContextPath()%>/LogoutServlet" class="btn">🚪 Logout</a>
        <a href="<%=request.getContextPath()%>/EditProfileServlet" class="btn">✏ Edit Profile</a>
    </div>

</div>

</body>
</html>