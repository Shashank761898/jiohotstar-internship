<%@ page import="com.example.model.User" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Hotstar Admin Dashboard</title>

<style>

body{
    margin:0;
    background:#0f1014;
    color:white;
    font-family:Arial,sans-serif;
}

.header{
    background:#111826;
    padding:20px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.logo{
    font-size:28px;
    color:#00A8FF;
    font-weight:bold;
}

.logout{
    color:white;
    text-decoration:none;
    background:red;
    padding:10px 18px;
    border-radius:6px;
}

.container{
    padding:30px;
}

.cards{
    display:flex;
    gap:20px;
    margin-top:30px;
}

.card{
    flex:1;
    background:#1b2535;
    padding:25px;
    border-radius:12px;
    text-align:center;
}

.card h2{
    margin:0;
    color:#00A8FF;
}

.btn{
    display:inline-block;
    margin-top:15px;
    padding:10px 20px;
    background:#00A8FF;
    color:white;
    text-decoration:none;
    border-radius:6px;
}

</style>

</head>

<body>

<div class="header">

<div class="logo">
Disney+ Hotstar Admin
</div>

<a href="logout" class="logout">
Logout
</a>

</div>

<div class="container">

<h1>Welcome Admin 👋</h1>

<p>Manage your streaming platform from here.</p>

<div class="cards">

<div class="card">
<h2>Movies</h2>

<p>Manage all movies</p>

<a href="movies" class="btn">
View Movies
</a>

</div>

<div class="card">

<h2>Add Movie</h2>

<p>Add new movies</p>

<a href="addMovie" class="btn">Add Movie</a>

</div>

<div class="card">

<h2>Users</h2>

<p>Manage users</p>

<a href="users" class="sub-btn">
    View Users
</a>

</div>

</div>

</div>

</body>

</html>