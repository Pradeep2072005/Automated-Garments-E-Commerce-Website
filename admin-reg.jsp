<%-- 
    Document   : admin-reg
    Created on : Jun 10, 2026, 3:33:55 PM
    Author     : DELL
--%>

<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Registration</title>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>

        body{
            min-height:100vh;
            background:
                linear-gradient(rgba(0,0,0,.6),rgba(0,0,0,.6)),
                url('img/admin-bg.jpg');
            background-size:cover;
            background-position:center;
        }

        .register-card{
            background:rgba(255,255,255,0.15);
            backdrop-filter:blur(10px);
            border-radius:25px;
            padding:40px;
            color:white;
            box-shadow:0px 8px 30px rgba(0,0,0,0.4);
        }

        .form-control{
            height:55px;
            border-radius:15px;
            border:none;
        }

        textarea.form-control{
            height:120px;
        }

        .btn-orange{
            background:#ff6b35;
            color:white;
            height:55px;
            border:none;
            border-radius:15px;
            font-size:20px;
            font-weight:bold;
        }

        .btn-orange:hover{
            background:#e85a24;
            color:white;
        }

        .title{
            font-size:3rem;
            font-weight:bold;
        }

    </style>

</head>

<body>

<div class="container py-5">

    <div class="row justify-content-center">

        <div class="col-lg-8">

            <div class="register-card">

                <h1 class="text-center title">
                    Admin Registration
                </h1>

                <p class="text-center fs-4 mb-4">
                    Create Admin Account for Automated Garments
                </p>

                <form action="admin-register-action.jsp" method="post">

                    <div class="row">

                        <div class="col-md-6 mb-4">
                            <label class="fw-bold mb-2">
                                Full Name
                            </label>

                            <input type="text"
                                   name="name"
                                   class="form-control"
                                   placeholder="Enter full name"
                                   required>
                        </div>

                        <div class="col-md-6 mb-4">
                            <label class="fw-bold mb-2">
                                Email Address
                            </label>

                            <input type="email"
                                   name="email"
                                   class="form-control"
                                   placeholder="Enter email"
                                   required>
                        </div>

                        <div class="col-md-6 mb-4">
                            <label class="fw-bold mb-2">
                                Mobile Number
                            </label>

                            <input type="text"
                                   name="phone"
                                   class="form-control"
                                   placeholder="Enter mobile number"
                                   required>
                        </div>

                        <div class="col-md-6 mb-4">
                            <label class="fw-bold mb-2">
                                Username
                            </label>

                            <input type="text"
                                   name="username"
                                   class="form-control"
                                   placeholder="Enter username"
                                   required>
                        </div>

                        <div class="col-md-12 mb-4">
                            <label class="fw-bold mb-2">
                                Address
                            </label>

                            <textarea name="address"
                                      class="form-control"
                                      placeholder="Enter address"></textarea>
                        </div>

                        <div class="col-md-6 mb-4">
                            <label class="fw-bold mb-2">
                                Password
                            </label>

                            <input type="password"
                                   name="password"
                                   class="form-control"
                                   placeholder="Create password"
                                   required>
                        </div>

                        <div class="col-md-6 mb-4">
                            <label class="fw-bold mb-2">
                                Confirm Password
                            </label>

                            <input type="password"
                                   name="cpassword"
                                   class="form-control"
                                   placeholder="Confirm password"
                                   required>
                        </div>

                    </div>

                    <div class="d-grid">
                        <button type="submit"
                                class="btn btn-orange">
                            Register
                        </button>
                    </div>

                    <div class="text-center mt-4">

                        Already have an account?

                        <a href="Admin.jsp"
                           class="text-warning fw-bold text-decoration-none">
                            Login Here
                        </a>

                    </div>

                </form>

            </div>

        </div>

    </div>

</div>

</body>
</html>