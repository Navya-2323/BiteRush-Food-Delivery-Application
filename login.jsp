<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Login Page</title>
  <link type="image/png" rel="icon" href="images/food app header logo.png">
  <style>

*{
    box-sizing:border-box;
    margin:0;
    padding:0;
}

body{

    font-family:Arial,sans-serif;

   background:
linear-gradient(rgba(0,0,0,0.82),
rgba(0,0,0,0.82)),
url('images/login-bg.jpg');
    background-size:cover;

    background-position:center;

    background-repeat:no-repeat;

    display:flex;

    justify-content:center;

    align-items:center;

    height:100vh;
}

/* LOGIN CARD */

.login-container{

    width:100%;

    max-width:420px;

    padding:40px;

    border-radius:24px;

    background:rgba(0,0,0,0.58);

    backdrop-filter:blur(14px);

    border:1px solid rgba(255,255,255,0.08);

    box-shadow:0 0 35px rgba(255,213,79,0.30);

    color:white;
}

/* HEADING */

.login-container h2{

    text-align:center;

    font-size:40px;

    line-height:1.3;

    margin-bottom:35px;

    color:#ffd54f;
}

/* LABELS */

.login-container label{

    display:block;

    margin-bottom:8px;

    font-weight:bold;

    color:#f5f5f5;

    font-size:15px;
}

/* INPUTS */

.login-container input{

    width:100%;

    padding:14px;

    margin-bottom:22px;

    border:none;

    outline:none;

    border-radius:12px;

    background:rgba(255,255,255,0.08);

    color:white;

    font-size:15px;

    transition:0.3s;
}

.login-container input:focus{

    border:1px solid #ffd54f;

    background:rgba(255,255,255,0.12);
}

/* PLACEHOLDER */

.login-container input::placeholder{

    color:#bbb;
}

/* LOGIN BUTTON */

.login-btn{

    width:100%;

    padding:15px;

    border:none;

    border-radius:14px;

    background:#ffd54f;
color:black;
    font-size:17px;

    font-weight:bold;

    cursor:pointer;

    transition:0.3s;
}

.login-btn:hover{

    background:#ffca28;
color:black;

    transform:translateY(-2px);
}

/* REGISTER TEXT */

.register-link{

    margin-top:22px;

    text-align:center;

    color:#ddd;

    font-size:15px;
}

.register-link a{

    color:#ffd54f;

    text-decoration:none;

    font-weight:bold;

    margin-left:5px;
}

.register-link a:hover{

    text-decoration:underline;
}

/* ERROR MESSAGE */

.error-message{

    color:#ffd54f;

    text-align:center;

    margin-bottom:15px;

    font-size:14px;

    font-weight:bold;
}

</style>
</head>
<body>

  <div class="login-container">
    <h2>Welcome Back!<br>Ready to feast?</h2>

    <form action="login" method="post">
      <label for="email">Email ID</label>
      <input type="email" id="email" name="email" required>

      <label for="password">Password</label>
      <input type="password" id="password" name="password" required>

      <!-- Error message -->
      <% if(request.getAttribute("error") != null) { %>
        <div class="error-message">
          <%= request.getAttribute("error") %>
        </div>
      <% } %>

      <button type="submit" class="login-btn">Login</button>
    </form>

    <p class="register-link">Don't have an account?<a href="userregistration.jsp">Register here</a></p>
  </div>

</body>
</html>