<!DOCTYPE html>
<html>
<head>

<title>Login Page</title>

<style>

body{
    font-family: Arial;
    background:#f4f4f4;
}

.login-box{

    width:350px;
    margin:100px auto;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0px 2px 10px gray;

}

h2{
    text-align:center;
    color:#ff6600;
}

input{

    width:100%;
    padding:10px;
    margin:10px 0;
    border:1px solid gray;
    border-radius:5px;

}

button{

    width:100%;
    padding:10px;
    background:#ff6600;
    color:white;
    border:none;
    border-radius:5px;
    font-size:16px;

}

button:hover{

    background:#e65c00;

}

</style>

</head>


<body>


<div class="login-box">

<h2>Login</h2>




<form action="<%=request.getContextPath()%>/LoginServlet" method="post">

    <input type="email" name="email" required>

    <input type="password" name="password" required>

    <button type="submit">Login</button>

</form>



</div>


</body>
</html>