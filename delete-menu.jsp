<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>Delete Menu</title>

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
    rgba(0,0,0,0.75),
    rgba(0,0,0,0.75)
    ),

    url('https://images.unsplash.com/photo-1555396273-367ea4eb4db5?q=80&w=1974&auto=format&fit=crop');

    background-size:cover;
    background-position:center;

    min-height:100vh;

    display:flex;
    justify-content:center;
    align-items:center;
}

.container{

    width:450px;

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(10px);

    padding:40px;

    border-radius:20px;

    color:white;

    text-align:center;
}

h1{
    margin-bottom:30px;
}

input{

    width:100%;

    padding:14px;

    border:none;

    border-radius:10px;

    outline:none;

    margin-bottom:25px;
}

.btn{

    width:100%;

    padding:15px;

    border:none;

    border-radius:10px;

    background:#ff3b30;

    color:white;

    font-size:18px;

    cursor:pointer;
}

.btn:hover{
    background:#e53935;
}

</style>

</head>

<body>

<div class="container">

    <h1>🗑 Delete Menu Item</h1>

    <form action="deleteMenu" method="post">

        <input type="number"
        name="menuid"
        placeholder="Enter menu ID to delete">

        <button class="btn">

            Delete Item

        </button>

    </form>

</div>

</body>
</html>