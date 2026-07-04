<%@ page contentType="text/html;charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Disney+ Hotstar Register</title>

<link rel="stylesheet" href="assets/css/style.css">

<style>
.register-box{
width:420px;
margin:80px auto;
background:#192133;
padding:35px;
border-radius:12px;
}

.register-box h2{
color:white;
text-align:center;
margin-bottom:25px;
}

.register-box p{
color:#ccc;
text-align:center;
margin-bottom:20px;
}

.register-box input{
width:100%;
padding:12px;
margin:10px 0;
border:none;
border-radius:5px;
font-size:16px;
}

.register-box button{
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

.register-box a{
color:#1f80e0;
text-decoration:none;
}
</style>

</head>

<body>

<div class="register-box">

<h2>Disney+ Hotstar</h2>
<p>Create your account</p>

<form action="register" method="post">

<input type="text"
name="username"
placeholder="Username"
required>

<input type="email"
name="email"
placeholder="Email"
required>

<input type="password"
name="password"
placeholder="Password"
required>

<button type="submit">
REGISTER
</button>

</form>

<br>

<center>
Already have an account?
<a href="login.jsp">Login</a>
</center>

</div>

</body>
</html>