<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.example.model.User"%>

<%
List<User> users = (List<User>)request.getAttribute("users");
%>

<!DOCTYPE html>
<html>
<head>

<title>Manage Users</title>

<link rel="stylesheet" href="assets/css/style.css">

<style>

table{
width:90%;
margin:40px auto;
border-collapse:collapse;
color:white;
background:#1b1b1b;
}

th,td{
padding:15px;
border:1px solid #333;
text-align:center;
}

th{
background:#0f79af;
}

.delete-btn{
background:#e50914;
color:white;
padding:8px 15px;
text-decoration:none;
border-radius:5px;
}

.delete-btn:hover{
background:red;
}

</style>

</head>

<body style="background:#0c111b;">

<nav class="navbar">

<img src="assets/img/logo.svg" class="logo">

<ul class="nav-links">
<li class="nav-items"><a href="admin.jsp">Dashboard</a></li>
<li class="nav-items"><a href="movies">Movies</a></li>
</ul>

</nav>

<br><br><br>

<h2 style="text-align:center;color:white;">
Registered Users
</h2>

<table>

<tr>

<th>ID</th>
<th>Username</th>
<th>Email</th>
<th>Role</th>
<th>Action</th>

</tr>

<%
for(User u:users){
%>

<tr>

<td><%=u.getId()%></td>

<td><%=u.getUsername()%></td>

<td><%=u.getEmail()%></td>

<td><%=u.getRole()%></td>

<td>

<a class="delete-btn"
href="deleteUser?id=<%=u.getId()%>"
onclick="return confirm('Delete this user?')">

Delete

</a>

</td>

</tr>

<%
}
%>

</table>

</body>
</html>