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
<title>Edit Profile</title>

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
    width:450px;
    margin:40px auto;
    background:white;
    padding:30px;
    border-radius:12px;
    box-shadow:0 3px 12px rgba(0,0,0,.2);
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
    border-radius:6px;
    font-size:15px;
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
    border-radius:6px;
    font-size:18px;
    cursor:pointer;
    margin-top:10px;
}

button:hover{
    background:#e65c00;
}

.back-link{
    text-align:center;
    margin-top:15px;
}

.back-link a{
    color:#ff6600;
    text-decoration:none;
    font-weight:bold;
}

.back-link a:hover{
    text-decoration:underline;
}
</style>
</head>
<body>

<div class="container">

    <h2>Edit Profile</h2>

    <form action="<%=request.getContextPath()%>/EditProfileServlet" method="post">

        <input type="text" name="name"
               value="<%= user != null ? user.getName() : "" %>"
               placeholder="Enter Name" required>

        <input type="text" name="mobile"
               value="<%= user != null ? user.getMobile() : "" %>"
               placeholder="Enter Mobile" required>

        <textarea name="address" placeholder="Enter Address" required><%= user != null ? user.getAddress() : "" %></textarea>

        <input type="text" name="city"
               value="<%= user != null ? user.getCity() : "" %>"
               placeholder="Enter City" required>

        <input type="text" name="pincode"
               value="<%= user != null ? user.getPincode() : "" %>"
               placeholder="Enter Pincode" required>

        <button type="submit">Update Profile</button>
    </form>

    <div class="back-link">
        <a href="<%=request.getContextPath()%>/ProfileServlet">Back to Profile</a>
    </div>

</div>

</body>
</html>