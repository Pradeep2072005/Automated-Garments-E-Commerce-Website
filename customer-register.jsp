<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Register</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            margin: 0;
            min-height: 100vh;
            font-family: Arial, sans-serif;
            background-image: linear-gradient(rgba(0,0,0,0.65), rgba(0,0,0,0.65)),
                url("img/cus-bg.jpg");
            background-size: cover;
            background-position: center;
        }

        .register-wrapper {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 15px;
        }

        .register-card {
            width: 650px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(14px);
            border: 1px solid rgba(255,255,255,0.25);
            border-radius: 25px;
            padding: 35px;
            color: white;
            box-shadow: 0 20px 40px rgba(0,0,0,0.35);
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

        .register-card h2 {
            text-align: center;
            font-weight: bold;
            margin-top:10px;
        }

        .register-card p {
            text-align: center;
            color: #e5e7eb;
            margin-bottom: 25px;
        }

        label {
            font-weight: 600;
        }

        .form-control {
            padding: 12px;
            border-radius: 12px;
            border: none;
        }

        .btn-register {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 14px;
            background: #ff6b35;
            color: white;
            font-size: 17px;
            font-weight: bold;
            margin-top: 10px;
        }

        .btn-register:hover {
            background: #e85d2a;
        }

        .btn-otp {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 12px;
            background: #ffc107;
            color: #000;
            font-weight: bold;
        }

        .btn-otp:hover {
            background: #e0a800;
        }

        .login-link {
            text-align: center;
            margin-top: 18px;
        }

        .login-link a {
            color: #ffd4c4;
            text-decoration: none;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="register-wrapper">
    <div class="register-card">

        <img src="img/logo.png" class="logo">

        <h2>Customer Registration</h2>
        <p>Create your account to shop garments online</p>

        <form action="customer-register-action.jsp" method="post">

            <div class="row">

                <div class="col-md-6 mb-3">
                    <label>Full Name</label>
                    <input type="text" name="full_name" class="form-control" placeholder="Enter full name" required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Email Address</label>
                    <input type="email" name="email" id="email" class="form-control" placeholder="Enter email" required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Mobile Number</label>
                    <input type="text" name="phone" class="form-control" placeholder="Enter mobile number" required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>City</label>
                    <input type="text" name="city" class="form-control" placeholder="Enter city" required>
                </div>

                <div class="col-md-12 mb-3">
                    <label>Delivery Address</label>
                    <textarea name="address" class="form-control" rows="3" placeholder="Enter delivery address" required></textarea>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Password</label>
                    <input type="password" name="password" class="form-control" placeholder="Create password" required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Confirm Password</label>
                    <input type="password" name="cpassword" class="form-control" placeholder="Confirm password" required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Enter OTP</label>
                    <input type="text" name="otp" class="form-control" placeholder="Enter OTP" required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>&nbsp;</label>
                    <button type="button" class="btn-otp" onclick="sendOTP()">
                        Send OTP
                    </button>
                </div>

            </div>

            <button type="submit" class="btn-register">
                Register
            </button>

            <div class="login-link">
                Already have an account?
                <a href="customer-login.jsp">Login here</a>
            </div>

        </form>

    </div>
</div>

<script>
function sendOTP(){

    var email = document.getElementById("email").value;

    if(email==""){
        alert("Enter Email First");
        return;
    }

    var xhr = new XMLHttpRequest();

    xhr.open("GET","send-otp.jsp?email="+email,true);

    xhr.onreadystatechange = function(){

        if(xhr.readyState == 4 && xhr.status == 200){

            alert("OTP Sent Successfully");
        }
    };

    xhr.send();
}
</script>

</body>
</html>