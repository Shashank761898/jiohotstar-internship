<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.example.model.Movie"%>
<%
com.example.model.User currentUser =
        (com.example.model.User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html>
<head>

<title>Disney+ Hotstar | My Watchlist</title>

<link rel="stylesheet" href="assets/css/style.css">

</head>

<body>

<nav class="navbar">

<img src="assets/img/logo.svg" class="logo">

<ul class="nav-links">
<li class="nav-items"><a href="movies">Movies</a></li>
<li class="nav-items"><a href="watchlist">Watchlist</a></li>
<li class="nav-items"><a href="profile.jsp">Profile</a></li>
<li class="nav-items"><a href="logout">Logout</a></li>
</ul>
<div class="right-container">

<%
if(currentUser==null){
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
Welcome, <%=currentUser.getUsername()%> 👋
</span>

<a href="profile.jsp" class="login-link">
PROFILE
</a>

<a href="logout" class="sub-btn"
style="text-decoration:none;padding:8px 18px;">
LOGOUT
</a>

<%
}
%>

</div>
</nav>

<br><br><br><br>

<h2 class="title">⭐ My Watchlist</h2>

<div class="card-container">

<%
List<Movie> movies=(List<Movie>)request.getAttribute("movies");

if(movies!=null){

for(Movie m:movies){

String image="AA.jpg";

if(m.getTitle().equalsIgnoreCase("Avengers: Endgame"))
image="aven.jpg";
else if(m.getTitle().equalsIgnoreCase("Bahubali"))
image="bahu.jpg";
else if(m.getTitle().equalsIgnoreCase("RRR"))
image="RRR_Poster.jpg";
else if(m.getTitle().equalsIgnoreCase("Pushpa"))
image="AA.jpg";
%>

<div class="card">

<img src="assets/img/<%=image%>" class="card-img">

<div class="card-body">

<h2 class="name"><%=m.getTitle()%></h2>

<p class="des"><%=m.getDescription()%></p>

<a href="removeWatchlist?id=<%=m.getId()%>">

<button class="watchlist-btn">

❌ Remove

</button>

</a>

</div>

</div>

<%
}
}
%>

</div>

</body>
</html>