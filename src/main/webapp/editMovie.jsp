<%@ page import="com.example.model.Movie" %>
<%
Movie movie = (Movie) request.getAttribute("movie");
%>

<!DOCTYPE html>
<html>
<head>

<title>Disney+ Hotstar | Edit Movie</title>

<link rel="stylesheet" href="assets/css/style.css">

<style>

.add-box{
    width:600px;
    margin:90px auto;
    background:#192133;
    padding:35px;
    border-radius:12px;
    color:white;
}

.add-box input,
.add-box textarea{
    width:100%;
    padding:12px;
    margin:10px 0;
    border:none;
    border-radius:6px;
    font-size:15px;
}

.add-box textarea{
    height:120px;
    resize:none;
}

.add-box button{
    width:100%;
    padding:14px;
    background:#1f80e0;
    border:none;
    border-radius:6px;
    font-size:18px;
    color:white;
    cursor:pointer;
}

.add-box h2{
    text-align:center;
    margin-bottom:20px;
}

</style>

</head>

<body>

<div class="add-box">

<h2>Edit Movie</h2>

<form action="editMovie" method="post">

<input type="hidden" name="id" value="<%= movie.getId() %>">

<label>Movie Title</label>
<input type="text" name="title"
value="<%= movie.getTitle() %>" required>

<label>Description</label>
<textarea name="description" required><%= movie.getDescription() %></textarea>

<label>Release Date</label>
<input type="date" name="releaseDate"
value="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(movie.getReleaseDate()) %>" required>

<label>Poster URL</label>
<input type="text" name="posterPath"
value="<%= movie.getPosterPath() %>" required>

<label>Video URL</label>
<input type="text" name="videoPath"
value="<%= movie.getVideoPath() %>" required>

<label>View Count</label>
<input type="number" name="viewCount"
value="<%= movie.getViewCount() %>" required>

<button type="submit">
UPDATE MOVIE
</button>

</form>

</div>

</body>
</html>