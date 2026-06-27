<%-- 
    Document   : payment
    Created on : Jun 8, 2026, 4:17:14 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Payment</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

        <style>
            body{
                background:#f4f7fb;
                font-family:Arial,sans-serif;
            }

            .navbar{
                background:#111827;
            }

            .navbar a{
                color:white !important;
                font-weight:600;
            }

            .payment-box{
                background:white;
                padding:30px;
                margin-top:50px;
                border-radius:20px;
                box-shadow:0 5px 20px rgba(0,0,0,0.10);
            }

            .payment-card{
                border:1px solid #ddd;
                border-radius:18px;
                padding:25px;
                text-align:center;
                transition:0.3s;
            }

            .payment-card:hover{
                transform:translateY(-5px);
                box-shadow:0 5px 18px rgba(0,0,0,0.12);
            }

            .summary-box{
                background:white;
                padding:25px;
                margin-top:50px;
                border-radius:20px;
                box-shadow:0 5px 20px rgba(0,0,0,0.10);
            }
        </style>
    </head>

    <body>

        <nav class="navbar navbar-expand-lg navbar-dark px-4">
            <a class="navbar-brand d-flex align-items-center" href="#">
                    <img src="img/logo.png"
                         alt="Automated Garments Logo"
                         width="70"
                         height="70"
                         class="me-2">

                    <div>
                        <h5 class="mb-0 text-white fw-bold">
                            AUTOMATED GARMENTS
                        </h5>
                        <small class="text-light">
                            E-Commerce
                        </small>
                    </div>
                </a>

            <div class="ms-auto">
                <a class="nav-link d-inline" href="products.jsp">Products</a>
                <a class="nav-link d-inline" href="cart.jsp">Cart</a>
                <a class="nav-link d-inline" href="customer-dashboard.jsp">Dashboard</a>
            </div>
        </nav>

        <div class="container">

            <div class="row">

                <div class="col-md-8">

                    <div class="payment-box">

                        <h3>Select Payment Method</h3>
                        <p class="text-muted">Choose your preferred payment option</p>

                        <div class="row g-4 mt-3">

                            <div class="col-md-4">
                                <div class="payment-card">
                                    <h5>UPI</h5>
                                    <p>Google Pay / PhonePe / Paytm</p>
                                    <button class="btn btn-primary w-100" onclick="paySuccess()">
                                        Pay Now
                                    </button>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="payment-card">
                                    <h5>Card Payment</h5>
                                    <p>Credit / Debit Card</p>
                                    <button class="btn btn-primary w-100" onclick="paySuccess()">
                                        Pay Now
                                    </button>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="payment-card">
                                    <h5>Cash on Delivery</h5>
                                    <p>Pay when product arrives</p>
                                    <button class="btn btn-success w-100" onclick="paySuccess()">
                                        Select
                                    </button>
                                </div>
                            </div>

                        </div>

                        <hr class="mt-4">

                        <h4>Card Details</h4>

                        <form>
                            <input type="text" class="form-control mb-3" placeholder="Card Holder Name">
                            <input type="text" class="form-control mb-3" placeholder="Card Number">

                            <div class="row">
                                <div class="col-md-6">
                                    <input type="text" class="form-control mb-3" placeholder="Expiry MM/YY">
                                </div>

                                <div class="col-md-6">
                                    <input type="password" class="form-control mb-3" placeholder="CVV">
                                </div>
                            </div>

                            <button type="button" class="btn btn-primary" onclick="paySuccess()">
                                Make Payment
                            </button>
                        </form>

                    </div>

                </div>

                <div class="col-md-4">

                    <div class="summary-box">

                        <h4>Order Summary</h4>

                        <hr>

                        <p>
                            Product Amount
                            <span class="float-end">₹2597</span>
                        </p>

                        <p>
                            Discount
                            <span class="float-end text-success">₹300</span>
                        </p>

                        <p>
                            Delivery Charge
                            <span class="float-end text-success">Free</span>
                        </p>

                        <hr>

                        <h5>
                            Payable Amount
                            <span class="float-end">₹2297</span>
                        </h5>

                    </div>

                </div>

            </div>

        </div>

        <script>
            function paySuccess() {
                alert("Payment Successful / Order Placed");
                window.location.href = "order-success.jsp";
            }
        </script>

    </body>
</html>