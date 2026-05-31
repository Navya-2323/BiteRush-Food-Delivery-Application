<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>Add Food Item</title>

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

    url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?q=80&w=1974&auto=format&fit=crop');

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

    border:1px solid rgba(255,255,255,0.2);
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

.input-box input,
.input-box textarea,
.input-box select{

    width:100%;

    padding:14px;

    border:none;

    border-radius:10px;

    outline:none;

    font-size:15px;
}

textarea{
    resize:none;
}

.btn{

    width:100%;

    padding:15px;

    border:none;

    border-radius:10px;

    background:#ff6f61;

    color:white;

    font-size:18px;

    cursor:pointer;

    transition:0.3s;
}

.btn:hover{

    background:#ff4c3f;

    transform:translateY(-3px);
}

</style>

</head>

<body>

<div class="container">

    <h1>🍔 Add Food Item</h1>

    <form action="addFood" method="post">

        <div class="input-box">

            <label>Food Name</label>

            <input type="text"
            name="foodName"
            placeholder="Enter food name">

        </div>


        <div class="input-box">

            <label>Description</label>

            <textarea
            name="description"
            rows="4"
            placeholder="Enter food description"></textarea>

        </div>


        <div class="input-box">

            <label>Price</label>

            <input type="number"
            name="price"
            placeholder="Enter price">

        </div>


        <div class="input-box">

            <label>Category</label>

            <select name="category">

                <option>Pizza</option>

                <option>Burger</option>

                <option>Biryani</option>

                <option>South Indian</option>

                <option>Dessert</option>

            </select>

        </div>


        <div class="input-box">

            <label>Image URL</label>

            <input type="text"
            name="imagepath"
            placeholder="Paste image URL">

        </div>


        <button class="btn">

            Add Food Item

        </button>

    </form>

</div>

</body>
</html>