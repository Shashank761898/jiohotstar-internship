<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Disney+ Hotstar | Add Movie</title>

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
.add-box textarea,
.add-box select{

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

<h2>🎬 Add New Movie</h2>

<form action="addMovie" method="post">

<label>Movie Title</label>

<input type="text"
name="title"
required>

<label>Description</label>

<textarea
name="description"
required></textarea>

<label>Release Date</label>

<input type="date"
name="releaseDate"
required>

<label>Poster</label>

<label>Poster URL</label>
<input type="text"
       name="posterPath"
       placeholder="Poster S3 URL"
       required>
<label>Video Path</label>

<input type="text"
name="videoPath"
placeholder="video S3 URL">

<label>Initial View Count</label>

<input type="number"
name="viewCount"
value="0">

<button type="submit">

ADD MOVIE

</button>

</form>

</div>

</body>
</html>