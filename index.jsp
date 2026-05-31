<!DOCTYPE html>
<html>
<head>
    <title>FoodZone</title>

    <style>

        body{
            margin:0;
            font-family:Arial;
            height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
            overflow:hidden;

            background:
            linear-gradient(
            rgba(0,0,0,0.55),
            rgba(0,0,0,0.55)
            ),

            url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?q=80&w=1974&auto=format&fit=crop');

            background-size:cover;
            background-position:center;
            background-repeat:no-repeat;
        }

        /* Navbar */

        .navbar{
            position:absolute;
            top:20px;
            right:40px;
        }

        .nav-btn{
            text-decoration:none;
            color:white;
            background:#ff6f61;
            padding:10px 18px;
            border-radius:8px;
            margin-left:10px;
            font-weight:bold;
            transition:0.3s;
        }

        .nav-btn:hover{
            background:#e65b50;
        }

        /* Center Content */

        .container{
            text-align:center;
            color:white;
            padding:40px;
            border-radius:20px;
        }

        h1{
            font-size:70px;
            margin-bottom:10px;
        }

        h2{
            font-size:30px;
            margin-bottom:35px;
            font-weight:normal;
        }

        .btn{
            padding:15px 35px;
            background:#ff6f61;
            color:white;
            text-decoration:none;
            border-radius:10px;
            font-size:22px;
            transition:0.3s;
        }

        .btn:hover{
            background:#e65b50;
        }

    </style>
</head>

<body>

    <!-- Top Right Buttons -->

    <div class="navbar">

        <a href="login.jsp" class="nav-btn">
            Sign In
        </a>

        <a href="register.jsp" class="nav-btn">
            Sign Up
        </a>

    </div>


    <!-- Center Content -->

    <div class="container">

        <h1>BiteRush</h1>

        <h2>
            Delicious food delivered to your doorstep
        </h2>

        <a href="login.jsp" class="btn">
            Order Now
        </a>

    </div>

</body>
</html>