<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String wholesaler = (String)session.getAttribute("wholesaler");
String wholesalerName = (String)session.getAttribute("wholesaler_name");

if(wholesaler == null){
    response.sendRedirect("wholesaler-login.jsp");
    return;
}

if(wholesalerName == null){
    wholesalerName = wholesaler;
}

String productName = request.getParameter("product_name");
String price = request.getParameter("price");
String minQuantity = request.getParameter("min_quantity");

if(productName == null) productName = "";
if(price == null) price = "0";
if(minQuantity == null) minQuantity = "1";

String savedAddress = "";

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    PreparedStatement ps = con.prepareStatement(
        "SELECT address FROM wholesaler_register WHERE email=?"
    );

    ps.setString(1, wholesaler);

    ResultSet rs = ps.executeQuery();

    if(rs.next()){
        savedAddress = rs.getString("address");
    }

    rs.close();
    ps.close();
    con.close();

}catch(Exception e){
    out.println(e);
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Bulk Order</title>
    <meta charset="UTF-8">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>
        body{
            background:#f4f7fb;
            font-family:Arial,sans-serif;
        }

        .order-card{
            background:white;
            border-radius:18px;
            padding:30px;
            box-shadow:0 5px 20px rgba(0,0,0,0.12);
            margin-top:45px;
            margin-bottom:40px;
        }

        .section-title{
            font-weight:bold;
            color:#ff6b35;
            margin-bottom:25px;
        }

        .payment-box{
            display:none;
            background:#f8fafc;
            border:1px solid #ddd;
            border-radius:12px;
            padding:18px;
            margin-bottom:15px;
        }

        footer{
            background:#111827;
            color:white;
            text-align:center;
            padding:18px;
            margin-top:50px;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
    <div class="container">

        <a class="navbar-brand d-flex align-items-center"
           href="wholesaler-dashboard.jsp">

            <img src="img/logo.png"
                 width="60"
                 height="60"
                 class="rounded-circle bg-white p-1 me-2">

            <div>
                <h5 class="mb-0 text-white fw-bold">
                    AUTOMATED GARMENTS
                </h5>
                <small class="text-light">
                    Wholesaler Panel
                </small>
            </div>

        </a>

        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarNav">

            <span class="navbar-toggler-icon"></span>

        </button>

        <div class="collapse navbar-collapse" id="navbarNav">

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link" href="index.jsp">
                        <i class="bi bi-house-door-fill"></i> Home
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="Available-Products.jsp">
                        <i class="bi bi-box-seam-fill"></i> Bulk Products
                    </a>
                </li>

                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle"
                       href="#"
                       role="button"
                       data-bs-toggle="dropdown">

                        <i class="bi bi-person-circle"></i>
                        <%= wholesalerName %>

                    </a>

                    <ul class="dropdown-menu dropdown-menu-end">

                        <li>
                            <a class="dropdown-item" href="wholesaler-cart.jsp">
                                <i class="bi bi-cart"></i> My Cart
                            </a>
                        </li>

                        <li>
                            <a class="dropdown-item" href="wholesaler-dashboard.jsp#orders">
                                <i class="bi bi-box-seam"></i> My Orders
                            </a>
                        </li>

                        <li><hr class="dropdown-divider"></li>

                        <li>
                            <a class="dropdown-item text-danger" href="wholesaler.jsp">
                                <i class="bi bi-box-arrow-right"></i> Logout
                            </a>
                        </li>

                    </ul>

                </li>

            </ul>

        </div>

    </div>
</nav>

<div class="container">

    <div class="order-card">

        <h2 class="section-title">
            <i class="bi bi-bag-check-fill"></i> Place Bulk Order
        </h2>

        <form action="bulk-order-action.jsp" method="post">

            <div class="mb-3">
                <label class="form-label">Product Name</label>
                <input type="text"
                       name="product_name"
                       class="form-control"
                       value="<%= productName %>"
                       readonly>
            </div>

            <div class="mb-3">
                <label class="form-label">Unit Price</label>
                <input type="text"
                       name="price"
                       id="price"
                       class="form-control"
                       value="<%= price %>"
                       readonly>
            </div>

            <div class="mb-3">
                <label class="form-label">Quantity</label>
                <input type="number"
                       name="quantity"
                       id="quantity"
                       class="form-control"
                       value="<%= minQuantity %>"
                       min="<%= minQuantity %>"
                       required
                       onkeyup="calculateTotal()"
                       onchange="calculateTotal()">
            </div>

            <div class="mb-3">
                <label class="form-label">Total Amount</label>
                <input type="text"
                       name="total_amount"
                       id="total_amount"
                       class="form-control"
                       readonly>
            </div>

            <div class="mb-3">
                <label class="form-label">Delivery Address</label>
                <textarea name="address"
                          class="form-control"
                          rows="4"
                          required><%= savedAddress %></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Payment Method</label>

                <select name="payment_method"
                        id="payment_method"
                        class="form-control"
                        onchange="showPaymentFields()"
                        required>

                    <option value="">Select Payment</option>
                    <option value="UPI">UPI</option>
                    <option value="Net Banking">Net Banking</option>
                    <option value="Card Payment">Card Payment</option>
                    <option value="Cash on Delivery">Cash on Delivery</option>

                </select>
            </div>

            <div id="upiBox" class="payment-box">
                <h5><i class="bi bi-phone-fill"></i> UPI Payment</h5>

                <div class="mb-3">
                    <label class="form-label">UPI ID</label>
                    <input type="text"
                           name="upi_id"
                           class="form-control"
                           placeholder="example@upi">
                </div>
            </div>

            <div id="netBox" class="payment-box">
                <h5><i class="bi bi-bank"></i> Net Banking</h5>

                <div class="mb-3">
                    <label class="form-label">Select Bank</label>
                    <select name="bank_name" class="form-control">
                        <option value="">Select Bank</option>
                        <option value="SBI">SBI</option>
                        <option value="Indian Bank">Indian Bank</option>
                        <option value="ICICI Bank">ICICI Bank</option>
                        <option value="HDFC Bank">HDFC Bank</option>
                        <option value="Axis Bank">Axis Bank</option>
                    </select>
                </div>
            </div>

            <div id="cardBox" class="payment-box">
                <h5><i class="bi bi-credit-card-fill"></i> Card Payment</h5>

                <div class="mb-3">
                    <label class="form-label">Card Holder Name</label>
                    <input type="text"
                           name="card_holder"
                           class="form-control"
                           placeholder="Enter card holder name">
                </div>

                <div class="mb-3">
                    <label class="form-label">Card Number</label>
                    <input type="text"
                           name="card_number"
                           class="form-control"
                           maxlength="16"
                           placeholder="Enter 16 digit card number">
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Expiry Date</label>
                        <input type="month"
                               name="expiry"
                               class="form-control">
                    </div>

                    <div class="col-md-6 mb-3">
                        <label class="form-label">CVV</label>
                        <input type="password"
                               name="cvv"
                               class="form-control"
                               maxlength="3"
                               placeholder="CVV">
                    </div>
                </div>
            </div>

            <div id="codBox" class="payment-box">
                <h5><i class="bi bi-cash-stack"></i> Cash on Delivery</h5>
                <p class="text-muted mb-0">
                    You can pay when the product is delivered.
                </p>
            </div>

            <button type="submit" class="btn btn-success">
                <i class="bi bi-check-circle-fill"></i> Place Bulk Order
            </button>

            <a href="Available-Products.jsp" class="btn btn-secondary">
                <i class="bi bi-arrow-left-circle"></i> Back
            </a>

        </form>

    </div>

</div>

<footer>
    <p>© 2026 Automated Garments E-Commerce | Wholesaler Panel</p>
</footer>

<script>
function calculateTotal(){
    var price = parseFloat(document.getElementById("price").value);
    var qty = parseInt(document.getElementById("quantity").value);

    if(!isNaN(price) && !isNaN(qty)){
        document.getElementById("total_amount").value = price * qty;
    }else{
        document.getElementById("total_amount").value = 0;
    }
}

function showPaymentFields(){

    var method = document.getElementById("payment_method").value;

    document.getElementById("upiBox").style.display = "none";
    document.getElementById("netBox").style.display = "none";
    document.getElementById("cardBox").style.display = "none";
    document.getElementById("codBox").style.display = "none";

    if(method === "UPI"){
        document.getElementById("upiBox").style.display = "block";
    }else if(method === "Net Banking"){
        document.getElementById("netBox").style.display = "block";
    }else if(method === "Card Payment"){
        document.getElementById("cardBox").style.display = "block";
    }else if(method === "Cash on Delivery"){
        document.getElementById("codBox").style.display = "block";
    }
}

window.onload = function(){
    calculateTotal();
    showPaymentFields();
}
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>