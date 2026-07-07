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
<title>Add Restaurant</title>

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
.container{
    width:500px;
    margin:50px auto;
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 4px 15px rgba(0,0,0,.15);
}
h2{
    text-align:center;
    color:#ff6600;
    margin-bottom:20px;
}
input, textarea{
    width:100%;
    padding:12px;
    margin:10px 0;
    border:1px solid #ccc;
    border-radius:8px;
    font-size:16px;
}
textarea{
    resize:none;
    height:80px;
}
button{
    width:100%;
    padding:12px;
    background:#ff6600;
    color:white;
    border:none;
    border-radius:8px;
    font-size:18px;
    font-weight:bold;
    cursor:pointer;
}
button:hover{
    background:#e65c00;
}
.back{
    display:block;
    margin-top:15px;
    text-align:center;
    text-decoration:none;
    color:#ff6600;
    font-weight:bold;
}
</style>
</head>
<body>

<div class="container">
    <h2>🍴 Add Restaurant</h2>

    <form action="<%=request.getContextPath()%>/AdminAddRestaurantServlet" method="post">

        <input type="text" name="name" placeholder="Restaurant Name" required>

        <input type="text" name="cuisine" placeholder="Cuisine Type (Eg: Indian, Chinese)" required>

        <input type="text" name="rating" placeholder="Rating (Eg: 4.5)" required>

        <input type="number" name="deliveryTime" placeholder="Delivery Time in minutes (Eg: 30)" required>
        <input type="text" name="imagePath" placeholder="Image Path / Image URL" required>

        <textarea name="address" placeholder="Restaurant Address" required></textarea>

        <button type="submit">Add Restaurant</button>
    </form>

    <a href="admin_dashboard.jsp" class="back">⬅ Back to Dashboard</a>
</div>

</body>
</html>