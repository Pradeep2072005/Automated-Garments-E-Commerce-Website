<%-- 
    Document   : Admin
    Created on : Jun 5, 2026, 10:46:42 AM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>

    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>

        body{
            margin:0;
            padding:0;
            font-family:Arial,sans-serif;

            background:
                linear-gradient(rgba(0,0,0,.65),
                rgba(0,0,0,.65)),
                url("img/adminLogin.jpg");

            background-size:cover;
            background-position:center;
            height:100vh;
        }

        .login-container{
            height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
        }

        .login-card{
            width:420px;

            background:rgba(255,255,255,0.15);
            backdrop-filter:blur(10px);

            border-radius:25px;
            padding:35px;

            color:white;

            box-shadow:0 8px 30px rgba(0,0,0,.4);
        }

        .logo{
            width:90px;
            height:90px;
            border-radius:50%;
            background:white;
            padding:5px;
        }

        .title{
            font-family:"Times New Roman";
            font-weight:bold;
            margin-top:10px;
        }

        .input-group-text{
            background:#ff6b35;
            color:white;
            border:none;
        }

        .form-control{
            border:none;
            height:50px;
        }

        .btn-login{
            background:#ff6b35;
            color:white;
            border:none;
            height:50px;
            font-weight:bold;
            border-radius:10px;
        }

        .btn-login:hover{
            background:#e85a24;
            color:white;
        }

        a{
            text-decoration:none;
            color:#ffd4c4;
        }

        a:hover{
            color:white;
        }

    </style>
</head>

<body>

<div class="container login-container">

    <div class="login-card">

        <div class="text-center">
            <img src="img/logo.png" class="logo">
            <h2 class="title">Automated Garments</h2>
            <h5>Admin Login</h5>
            <p>Enter your credentials to access dashboard</p>
        </div>

        <form action="admin-login-action.jsp" method="post">

            <div class="mb-3">

                <label class="mb-2">Username</label>

                <div class="input-group">
                    <span class="input-group-text">
                        <i class="bi bi-person-fill"></i>
                    </span>

                   <input type="text" name="username" class="form-control" placeholder="Enter your name" required>
                </div>

            </div>

            <div class="mb-3">

                <label class="mb-2">Password</label>

                <div class="input-group">
                    <span class="input-group-text">
                        <i class="bi bi-lock-fill"></i>
                    </span>

                   <input type="password" name="password" class="form-control" placeholder="Enter your password" required>
                </div>

            </div>

            <button type="submit"
                    class="btn btn-login w-100">
                Login
            </button>

        </form>

        <div class="text-center mt-3">
            <a href="forgot-password.jsp">
                Forgot Password?
            </a>
        </div>

    </div>

</div>