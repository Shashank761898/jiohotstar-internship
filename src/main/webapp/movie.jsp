<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page import="com.example.model.Movie"%>
<%@ page import="com.example.model.User"%>

<%
Movie movie = (Movie)request.getAttribute("movie");
User currentUser = (User)session.getAttribute("user");
%>

<!DOCTYPE html>
<html>
<head>

<title><%=movie.getTitle()%></title>

<link rel="stylesheet" href="assets/css/style.css">

<style>

body{
background:#0c111b;
color:white;
font-family:Arial;
}

.container{
width:90%;
margin:100px auto;
display:flex;
gap:40px;
}

.poster{
width:320px;
height:480px;
border-radius:10px;
object-fit:cover;
}

.details{
flex:1;
}

.watch-btn{
display:inline-block;
margin-top:20px;
padding:12px 25px;
background:#1f80e0;
color:white;
text-decoration:none;
border-radius:6px;
font-weight:bold;
margin-right:10px;
}

.watchlist-btn{
display:inline-block;
margin-top:20px;
padding:12px 25px;
background:#e50914;
color:white;
text-decoration:none;
border-radius:6px;
font-weight:bold;
margin-right:10px;
}

</style>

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

<div class="container">

<img src="<%=movie.getPosterPath()%>" class="poster">

<div class="details">

<h1><%=movie.getTitle()%></h1>

<p><%=movie.getDescription()%></p>

<p><b>Release Date:</b> <%=movie.getReleaseDate()%></p>

<p><b>Views:</b> <%=movie.getViewCount()%></p>

<a class="watch-btn"
href="<%=movie.getVideoPath()%>"
target="_blank">
▶ Watch Trailer
</a>

<a class="watchlist-btn"
href="addToWatchlist?id=<%=movie.getId()%>">
⭐ Add Watchlist
</a>

<%
if(currentUser!=null &&
currentUser.getRole()==User.Role.ADMIN){
%>

<br><br>

<a class="watch-btn"
href="editMovie?id=<%=movie.getId()%>">
✏ Edit Movie
</a>

<a class="watchlist-btn"
href="deleteMovie?id=<%=movie.getId()%>"
onclick="return confirm('Are you sure you want to delete this movie?');">
🗑 Delete Movie
</a>

<%
}
%>

</div>

</div>

</body>

</html>