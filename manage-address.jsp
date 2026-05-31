<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<head>

<title>Manage Address</title>

<style>

body{

    font-family:Arial;

    background:#111;

    color:white;

    padding:40px;
}

form{

    width:400px;

    margin:auto;

    background:#222;

    padding:30px;

    border-radius:12px;
}

input{

    width:100%;

    padding:12px;

    margin-bottom:15px;
}

button{

    width:100%;

    padding:12px;

    background:gold;

    border:none;

    font-weight:bold;
}

</style>

</head>

<body>

<form action="saveAddress" method="post">

<h2>📍 Add Address</h2>

<input type="text"
name="fullname"
placeholder="Full Name">

<input type="text"
name="phone"
placeholder="Phone">

<input type="text"
name="address"
placeholder="Address">

<input type="text"
name="city"
placeholder="City">

<input type="text"
name="pincode"
placeholder="Pincode">

<button>

Save Address

</button>

</form>

</body>

</html>