<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>Update Menu</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{

    font-family:Arial;

    background:
    linear-gradient(
    rgba(0,0,0,0.7),
    rgba(0,0,0,0.7)
    ),

    url('https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?q=80&w=1974&auto=format&fit=crop');

    background-size:cover;
    background-position:center;

    min-height:100vh;

    display:flex;
    justify-content:center;
    align-items:center;
}

.container{

    width:500px;

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(10px);

    padding:40px;

    border-radius:20px;

    color:white;
}

h1{
    text-align:center;
    margin-bottom:30px;
}

.input-box{
    margin-bottom:20px;
}

.input-box label{
    display:block;
    margin-bottom:8px;
    font-weight:bold;
}

.input-box input{

    width:100%;

    padding:14px;

    border:none;

    border-radius:10px;

    outline:none;
}

.btn{

    width:100%;

    padding:15px;

    border:none;

    border-radius:10px;

    background:#ff9800;

    color:white;

    font-size:18px;

    cursor:pointer;
}

.btn:hover{
    background:#f57c00;
}

</style>

</head>

<body>

<div class="container">

    <h1>✏ Update Menu Item</h1>

    <form action="updateMenu" method="post">

        <div class="input-box">

            <label>Menu ID</label>

            <input type="number"
            name="menuid"
            placeholder="Enter menu ID">

        </div>


        <div class="input-box">

            <label>New Food Name</label>

            <input type="text"
            name="foodName"
            placeholder="Enter updated food name">

        </div>


        <div class="input-box">

            <label>New Price</label>

            <input type="number"
            name="price"
            placeholder="Enter updated price">

        </div>


        <button class="btn">

            Update Menu

        </button>

    </form>

</div>

</body>
</html>