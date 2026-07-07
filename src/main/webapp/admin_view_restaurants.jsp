<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.food.model.Restaurant"%>

<%
String admin = (String) session.getAttribute("admin");
if(admin == null){
    response.sendRedirect("admin_login.jsp");
    return;
}

List<Restaurant> restaurantList =
        (List<Restaurant>) request.getAttribute("restaurantList");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin - View Restaurants</title>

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
    width:95%;
    margin:30px auto;
}
table{
    width:100%;
    border-collapse:collapse;
    background:white;
    box-shadow:0 4px 15px rgba(0,0,0,.15);
    border-radius:10px;
    overflow:hidden;
}
th{
    background:#ff6600;
    color:white;
    padding:14px;
    font-size:17px;
}
td{
    padding:14px;
    text-align:center;
    border-bottom:1px solid #ddd;
    font-size:15px;
}
tr:hover{
    background:#fff7f0;
}
img{
    width:80px;
    height:60px;
    border-radius:8px;
    object-fit:cover;
}
.btn{
    padding:8px 14px;
    text-decoration:none;
    border-radius:6px;
    color:white;
    font-weight:bold;
}
.delete{
    background:#e53935;
}
.delete:hover{
    background:#c62828;
}
.back{
    display:inline-block;
    margin-top:20px;
    padding:12px 20px;
    background:#ff6600;
    color:white;
    text-decoration:none;
    border-radius:8px;
    font-weight:bold;
}
</style>
</head>
<body>

<div class="header">🍴 Admin - View Restaurants</div>

<div class="container">

<table>
    <tr>
        <th>Image</th>
        <th>Name</th>
        <th>Cuisine</th>
        <th>Rating</th>
        <th>Delivery Time</th>
        <th>Status</th>
        <th>Address</th>
        <th>Action</th>
    </tr>

<%
if(restaurantList != null && !restaurantList.isEmpty()){
    for(Restaurant r : restaurantList){
%>
    <tr>
        <td><img src="<%=r.getImagePath()%>" alt="restaurant"></td>
        <td><%=r.getRestaurantName()%></td>
        <td><%=r.getCuisineType()%></td>
        <td><%=r.getRating()%></td>
        <td><%=r.getDeliveryTime()%> mins</td>
        <td><%=r.getStatus()%></td>
        <td><%=r.getAddress()%></td>
        <td>
            <a class="btn delete"
               href="<%=request.getContextPath()%>/DeleteRestaurantServlet?restaurantName=<%=r.getRestaurantName()%>"
               onclick="return confirm('Delete this restaurant?')">
               Delete
            </a>
        </td>
    </tr>
<%
    }
}
%>

</table>

<a href="admin_dashboard.jsp" class="back">⬅ Back to Dashboard</a>

</div>

</body>
</html>