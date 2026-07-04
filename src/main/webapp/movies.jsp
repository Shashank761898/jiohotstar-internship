<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.example.model.Movie"%>
<%@ page import="com.example.model.User"%>

<%
User currentUser = (User) session.getAttribute("user");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Disney+ Hotstar</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>

<body>
<h1 style="color:red">TEST PAGE</h1>
<nav class="navbar">

    <img src="assets/img/logo.svg" class="logo" alt="Disney+ Hotstar">

    <ul class="nav-links">
        <li class="nav-items"><a href="index.jsp">Home</a></li>
        <li class="nav-items"><a href="movies">Movies</a></li>
        <li class="nav-items"><a href="watchlist">Watchlist</a></li>
        <li class="nav-items"><a href="profile.jsp">Profile</a></li>
    </ul>

    <div class="right-container">

<%
if(currentUser == null){
%>

<a href="login.jsp" class="login-link">LOGIN</a>

<a href="register.jsp"
   class="sub-btn"
   style="text-decoration:none;padding:8px 18px;">
REGISTER
</a>

<%
}else{
%>

<span style="color:white;margin-right:15px;">
Welcome, <%= currentUser.getUsername() %>
</span>

<a href="profile.jsp" class="login-link">PROFILE</a>

<a href="logout"
   class="sub-btn"
   style="text-decoration:none;padding:8px 18px;">
LOGOUT
</a>

<%
}
%>

    </div>

</nav>

<br><br><br><br><br>

<h2 class="title">Trending Movies</h2>

<div class="card-container">

<%
List<Movie> movies = (List<Movie>) request.getAttribute("movies");

if(movies != null){

for(Movie m : movies){
%>

<div class="card">

<h3>
    <a href="movie?id=<%=m.getId()%>">OPEN DETAILS</a>
</h3>

<a href="movie?id=<%=m.getId()%>">
    <img src="<%=m.getPosterPath()%>" class="card-img">
</a>

<div class="card-body">

<h2 class="name">
<%=m.getTitle()%>
</h2>

<p class="des">
<%=m.getDescription()%>
</p>

<a class="watchlist-btn"
href="addToWatchlist?id=<%=m.getId()%>">
⭐ Add Watchlist
</a>

<%
if(currentUser != null &&
currentUser.getRole() == User.Role.ADMIN){
%>

<br>

<a href="editMovie?id=<%=m.getId()%>">
✏ Edit
</a>

|

<a href="deleteMovie?id=<%=m.getId()%>"
   onclick="return confirm('Are you sure you want to delete this movie?')">
    🗑 Delete
</a>

<%
}
%>

</div>

</div>

<%
}
}
%>

</div>

</body>
</html>