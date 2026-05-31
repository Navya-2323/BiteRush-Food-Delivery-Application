<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Registration Page</title>
    <link type="image/png" rel="icon" href="images/food app header logo.png">
    <style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{

    font-family:Arial,sans-serif;

    background:
    linear-gradient(rgba(0,0,0,0.84),
    rgba(0,0,0,0.84)),
    url('images/user-register-bg.jpg');

    background-size:cover;
    background-position:center;
    background-repeat:no-repeat;

    display:flex;
    justify-content:center;
    align-items:center;

    min-height:100vh;

    padding:40px 0;
}

/* FORM CONTAINER */

.form-container{

    width:100%;
    max-width:520px;

    padding:40px;

    border-radius:24px;

    background:rgba(0,0,0,0.72);

    backdrop-filter:blur(14px);

    border:1px solid rgba(255,255,255,0.08);

    box-shadow:0 0 35px rgba(255,213,79,0.28);

    color:white;
}

/* HEADING */

.form-container h2{

    text-align:center;

    margin-bottom:35px;

    color:#ffd54f;

    font-size:40px;
}

/* LABELS */

.form-container label{

    display:block;

    margin-bottom:8px;

    font-weight:bold;

    color:#f5f5f5;

    font-size:15px;
}

/* INPUTS */

.form-container input,
.form-container textarea,
.form-container select{

    width:100%;

    padding:14px;

    margin-bottom:22px;

    border:none;

    border-radius:12px;

    background:rgba(255,255,255,0.08);

    color:white;

    font-size:15px;

    outline:none;

    transition:0.3s;
}

/* PLACEHOLDER */

.form-container input::placeholder,
.form-container textarea::placeholder{

    color:#bbb;
}

/* FOCUS EFFECT */

.form-container input:focus,
.form-container textarea:focus,
.form-container select:focus{

    border:1px solid #ffd54f;

    background:rgba(255,255,255,0.12);
}

/* SELECT OPTIONS */

.form-container select{

    color:white;
}

.form-container select option{

    background:black;
    color:white;
}

/* SUBMIT BUTTON */

.form-container button[type="submit"]{

    width:100%;

    padding:15px;

    background:#ffd54f;

    color:black;

    font-size:17px;

    font-weight:bold;

    border:none;

    border-radius:14px;

    cursor:pointer;

    transition:0.3s;
}

/* BUTTON HOVER */

.form-container button[type="submit"]:hover{

    background:#ffca28;

    transform:translateY(-2px);
}

</style>
</head>
<body>
  <div class="form-container">
    <h2>User Registration</h2>
    <form action="user-registration" method="post" id="user-form">
      <label for="name">Full Name</label>
      <input type="text" id="name" name="name" required>

      <label for="username">Username</label>
      <input type="text" id="username" name="username" required>

      <label for="password">Password</label>
      <input type="password" id="password" name="password" required>

      <label for="email">Email</label>
      <input type="email" id="email" name="email" required>

      <label for="phone">Phone Number</label>
      <input type="tel" id="phone" name="phonenumber" required>

      <label for="address">Address</label>
      <textarea id="address" name="address" rows="3" required></textarea>

      <label for="role">Role</label>
      <select id="role" name="role" required>
        <option value="">Select Role</option>
        <option value="Customer">Customer</option>
        <option value="Restaurant Admin">Restaurant Admin</option>
        <option value="Delivery Agent">Delivery Agent</option>
        <option value="Super Admin">Super Admin</option>
      </select>

      <button type="submit">Submit</button>
    </form>
  </div>
</body>
</html>