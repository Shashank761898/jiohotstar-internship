<%@ page contentType="text/html;charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Disney+ Hotstar Login</title>

<link rel="stylesheet" href="assets/css/style.css">

<style>
.login-box{
width:400px;
margin:120px auto;
background:#192133;
padding:35px;
border-radius:12px;
}

.login-box h2{
color:white;
text-align:center;
margin-bottom:25px;
}

.login-box input{
width:100%;
padding:12px;
margin:10px 0;
border:none;
border-radius:5px;
font-size:16px;
}

.login-box button{
width:100%;
padding:12px;
margin-top:15px;
background:#1f80e0;
color:white;
border:none;
border-radius:5px;
font-size:17px;
cursor:pointer;
}

.login-box a{
color:#1f80e0;
text-decoration:none;
}
</style>

</head>

<body>

<div class="login-box">

<h2>Disney+ Hotstar</h2>
<p style="color:white;text-align:center;">Sign in to continue</p>

<form action="login" method="post">

<input type="text"
name="username"
placeholder="Username"
required>

<input type="password"
name="password"
placeholder="Password"
required>

<button type="submit">
LOGIN
</button>

</form>

<br>

<center>

Don't have an account?

<a href="register.jsp">

Register

</a>

</center>

</div>

</body>
</html>