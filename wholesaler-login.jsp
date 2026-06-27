<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Wholesaler Login</title>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>

        body{
            margin:0;
            min-height:100vh;
            font-family:Arial,sans-serif;

            background-image:
                linear-gradient(rgba(0,0,0,0.65),
                rgba(0,0,0,0.65)),
                url("img/whole-bg.jpg");

            background-size:cover;
            background-position:center;
        }

        .login-wrapper{
            min-height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
        }

        .login-card{
            width:420px;

            background:rgba(255,255,255,0.15);
            backdrop-filter:blur(14px);

            padding:35px;
            border-radius:22px;

            color:white;

            box-shadow:0 20px 40px rgba(0,0,0,0.35);
        }

        .logo{
            width:90px;
            height:90px;
            border-radius:50%;
            background:white;
            padding:5px;
        }

        .login-card h2{
            text-align:center;
            font-weight:bold;
            margin-top:15px;
        }

        .login-card p{
            text-align:center;
            color:#e5e7eb;
        }

        .form-control{
            padding:13px;
            border-radius:12px;
            border:none;
        }

        .btn-login{
            width:100%;
            padding:13px;
            border:none;
            border-radius:12px;

            background:#ff6b35;
            color:white;
            font-weight:bold;
        }

        .btn-login:hover{
            background:#e85d2a;
        }

        a{
            color:#93c5fd;
            text-decoration:none;
            font-weight:bold;
        }

        a:hover{
            color:white;
        }

    </style>

</head>

<body>

<div class="login-wrapper">

    <div class="login-card">

        <div class="text-center">
            <img src="img/logo.png" class="logo">
        </div>

        <h2>Wholesaler Login</h2>
        <p>Login after admin approval</p>

        <form action="wholesaler-login-action.jsp" method="post">

            <div class="mb-3">

                <label class="mb-2">Email:</label>

                <input type="email"
                       name="email"
                       class="form-control"
                       placeholder="Enter Your Mail Id"
                       required>

            </div>

            <div class="mb-3">

                <label class="mb-2">Password:</label>

                <input type="password"
                       name="password"
                       class="form-control"
                       placeholder="Enter Password"
                       required>

            </div>

            <button type="submit" class="btn-login">
                Login
            </button>

        </form>

        <p class="mt-3">
            Not registered?
            <a href="wholesalar-reg.jsp">
                Register here
            </a><br>
            <a href="#">Forget Password</a>
        </p>

    </div>

</div>

</body>
</html>