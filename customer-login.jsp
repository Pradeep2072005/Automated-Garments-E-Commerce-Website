<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Login</title>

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
                url("img/cus-bg.jpg");

            background-size:cover;
            background-position:center;
            background-repeat:no-repeat;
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
            border-radius:25px;

            color:white;

            box-shadow:0 20px 40px rgba(0,0,0,0.35);
        }

        .logo{
            width:90px;
            height:90px;
            border-radius:50%;
            background:white;
            padding:5px;
            display:block;
            margin:auto;
        }

        .login-card h2{
            text-align:center;
            font-weight:bold;
            margin-top:15px;
        }

        .login-card p{
            text-align:center;
            color:#e5e7eb;
            margin-bottom:25px;
        }

        .form-control{
            padding:12px;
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

            font-size:16px;
            font-weight:bold;
        }

        .btn-login:hover{
            background:#e85d2a;
        }

        .register-link{
            text-align:center;
            margin-top:15px;
        }

        .register-link a{
            color:#93c5fd;
            text-decoration:none;
            font-weight:bold;
        }

    </style>
</head>

<body>

<div class="login-wrapper">

    <div class="login-card">

        <img src="img/logo.png" class="logo">

        <h2>Customer Login</h2>

        <p>Login to shop your favorite garments</p>

        <form action="customer-login-action.jsp" method="post">

            <div class="mb-3">
                <label>Email id:</label>
                <input type="email"
                       name="email"
                       class="form-control"
                       placeholder="Enter email id"
                       required>
            </div>

            <div class="mb-3">
                <label>Password:</label>
                <input type="password"
                       name="password"
                       class="form-control"
                       placeholder="Enter Password"
                       required>
            </div>

            <button type="submit"
                    class="btn-login">
                Login
            </button>

        </form>

        <div class="register-link">
            New Customer?
            <a href="customer-register.jsp">
                Register Here
            </a><br>
            <a href="#">Forget Password</a>
        </div>

    </div>

</div>

</body>
</html>