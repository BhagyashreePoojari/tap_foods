<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
String admin = (String) session.getAttribute("admin");
if(admin == null){
    response.sendRedirect("admin_login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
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
    background:#ff6600;
    color:white;
    padding:20px;
    text-align:center;
    font-size:30px;
    font-weight:bold;
}
.container{
    width:90%;
    margin:30px auto;
}
.card-container{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
    gap:25px;
}
.card{
    background:white;
    padding:30px;
    text-align:center;
    border-radius:15px;
    box-shadow:0 4px 15px rgba(0,0,0,.15);
}
.card h2{
    color:#ff6600;
    margin-bottom:15px;
}
.card a{
    display:inline-block;
    margin-top:15px;
    text-decoration:none;
    background:#ff6600;
    color:white;
    padding:12px 20px;
    border-radius:8px;
    font-weight:bold;
}
</style>
</head>
<body>

<div class="header">⚙ Admin Dashboard</div>

<div class="container">
    <div class="card-container">

        <div class="card">
            <h2>🍴 Add Restaurant</h2>
            <a href="addRestaurant.jsp">Open</a>
        </div>

        <div class="card">
            <h2>📋 View Restaurants</h2>
            <a href="AdminRestaurantListServlet">Open</a>
        </div>

        <div class="card">
            <h2>🍔 Add Menu Item</h2>
            <a href="addMenu.jsp">Open</a>
        </div>

        <div class="card">
            <h2>📜 View Orders</h2>
            <a href="AdminOrdersServlet">Open</a>
        </div>

        <div class="card">
            <h2>👥 View Users</h2>
            <a href="AdminUsersServlet">Open</a>
        </div>

        <div class="card">
            <h2>🚪 Logout</h2>
            <a href="<%=request.getContextPath()%>/AdminLogoutServlet">Logout</a>
        </div>

    </div>
</div>

</body>
</html>