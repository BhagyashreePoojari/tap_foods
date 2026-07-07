<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register - FoodHub</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:#f4f4f4;
}

.container{
    width:450px;
    margin:40px auto;
    background:white;
    padding:30px;
    border-radius:12px;
    box-shadow:0 2px 12px rgba(0,0,0,.2);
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

.login-link{
    text-align:center;
    margin-top:15px;
}

.login-link a{
    color:#ff6600;
    text-decoration:none;
    font-weight:bold;
}

.login-link a:hover{
    text-decoration:underline;
}
</style>

</head>
<body>

<div class="container">

    <h2>Create Account</h2>

  <form action="<%=request.getContextPath()%>/RegisterServlet" method="post">

    <input type="text" name="name" placeholder="Enter Full Name" required>

    <input type="email" name="email" placeholder="Enter Email" required>

    <input type="password" name="password" placeholder="Enter Password" required>

    <input type="text" name="phone" placeholder="Enter Mobile Number" required>

    <textarea name="address" placeholder="Enter Address" required></textarea>

    <input type="text" name="city" placeholder="Enter City" required>

    <input type="text" name="pincode" placeholder="Enter Pincode" required>

    <button type="submit">Register</button>
</form>
    <div class="login-link">
        Already have an account?
        <a href="login.jsp">Login</a>
    </div>

</div>

</body>
</html>