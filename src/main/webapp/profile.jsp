<%@ page import="com.example.model.User"%>
<%
User currentUser = (User) session.getAttribute("user");
if(currentUser == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Profile</title>
<link rel="stylesheet" href="assets/css/style.css">
</head>

<body>

<nav class="navbar">

<img src="assets/img/logo.svg" class="logo">

<ul class="nav-links">
<li class="nav-items"><a href="index.jsp">Home</a></li>
<li class="nav-items"><a href="movies">Movies</a></li>
<li class="nav-items"><a href="watchlist">Watchlist</a></li>
</ul>

</nav>

<div style="width:450px;
margin:120px auto;
background:#192133;
padding:30px;
border-radius:10px;
color:white;">

<h2>My Profile</h2>

<hr><br>

<p><b>Username:</b> <%=currentUser.getUsername()%></p>

<br>

<p><b>Email:</b> <%=currentUser.getEmail()%></p>

<br>

<p><b>Role:</b> <%=currentUser.getRole()%></p>

<br><br>

<a href="logout" class="sub-btn"
style="text-decoration:none;padding:10px 20px;">
Logout
</a>

</div>

</body>
</html>