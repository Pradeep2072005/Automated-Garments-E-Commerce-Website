<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Wholesaler Register</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body{
            margin:0;
            font-family:Arial, sans-serif;
            min-height:100vh;
            background-image:linear-gradient(rgba(0,0,0,0.65),rgba(0,0,0,0.65)),
            url("img/whole-bg.jpg");
            background-size:cover;
            background-position:center;
            background-attachment:fixed;
        }

        .register-wrapper{
            min-height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
            padding:40px 15px;
        }

        .register-card{
            width:850px;
            background:rgba(255,255,255,0.15);
            backdrop-filter:blur(14px);
            border:1px solid rgba(255,255,255,0.25);
            border-radius:25px;
            padding:35px;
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

        .register-card h2{
            text-align:center;
            font-weight:bold;
            margin-top:10px;
        }

        .register-card p{
            text-align:center;
            color:#e5e7eb;
            margin-bottom:30px;
        }

        label{
            font-weight:600;
            margin-bottom:6px;
        }

        .form-control,
        .form-select{
            padding:12px;
            border-radius:12px;
            border:none;
        }

        .proof-box{
            background:rgba(255,255,255,0.12);
            border:1px dashed rgba(255,255,255,0.6);
            border-radius:15px;
            padding:18px;
            margin-top:5px;
        }

        .small-note{
            font-size:13px;
            color:#e5e7eb;
            margin-top:6px;
        }

        .btn-register{
            width:100%;
            padding:14px;
            border:none;
            border-radius:14px;
            background:#ff6b35;
            color:white;
            font-size:17px;
            font-weight:bold;
            margin-top:15px;
        }

        .btn-register:hover{
            background:#e85d2a;
        }

        .login-link{
            text-align:center;
            margin-top:18px;
        }

        .login-link a{
            color:#ffd4c4;
            text-decoration:none;
            font-weight:bold;
        }

        @media(max-width:768px){
            .register-card{
                width:100%;
                padding:25px;
            }
        }
    </style>
</head>

<body>

<div class="register-wrapper">

    <div class="register-card">

        <img src="img/logo.png" class="logo">

        <h2>Wholesaler Registration</h2>
        <p></p>

        <form action="WholesalerRegisterServlet" method="post" enctype="multipart/form-data">

            <div class="row">

                <div class="col-md-6 mb-3">
                    <label>Company Name</label>
                    <input type="text" name="company_name" class="form-control" placeholder="Enter company name" required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Owner Name</label>
                    <input type="text" name="owner_name" class="form-control" placeholder="Enter owner name" required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Email Address</label>
                    <input type="email" name="email" class="form-control" placeholder="Enter email" required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Mobile Number</label>
                    <input type="text" name="phone" class="form-control" placeholder="Enter mobile number" required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>GST Number</label>
                    <input type="text" name="gst_number" class="form-control" placeholder="Enter GST number" required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Business Type</label>
                    <select name="business_type" class="form-select" required>
                        <option value="">Select Business Type</option>
                        <option value="Textile Distributor">Textile Distributor</option>
                        <option value="Retail Shop">Retail Shop</option>
                        <option value="Boutique">Boutique</option>
                        <option value="Garment Seller">Garment Seller</option>
                    </select>
                </div>

                <div class="col-md-12 mb-3">
                    <label>Business Address</label>
                    <textarea name="address" class="form-control" rows="3" placeholder="Enter business address" required></textarea>
                </div>

                <div class="col-md-12 mb-3">
    <label>Upload Business Proof</label>
    <input type="file"
           name="proof_file"
           class="form-control"
           accept=".jpg,.jpeg,.png,.pdf"
           required>
</div>

                <div class="col-md-6 mb-3">
                    <label>Password</label>
                    <input type="password" name="password" class="form-control" placeholder="Create password" required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Confirm Password</label>
                    <input type="password" name="cpassword" class="form-control" placeholder="Confirm password" required>
                </div>

            </div>

            <button type="submit" class="btn-register">
                Submit Registration
            </button>

            <div class="login-link">
                Already registered?
                <a href="wholesaler-login.jsp">Login here</a>
            </div>

        </form>

    </div>

</div>

</body>
</html>