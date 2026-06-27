<%@ page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String customer = (String) session.getAttribute("customer");

if(customer == null){
    response.sendRedirect("customer-login.jsp");
    return;
}

String buyNow = request.getParameter("buy_now");

String productName = request.getParameter("product_name");
String priceStr = request.getParameter("price");
String image = request.getParameter("image");
String qtyStr = request.getParameter("quantity");

String[] selectedItems = request.getParameterValues("selected_item");

boolean isBuyNow = (buyNow != null && buyNow.equals("yes"));

if(!isBuyNow){
    if(selectedItems == null || selectedItems.length == 0){
        response.sendRedirect("cart.jsp");
        return;
    }
}

String fullName = "";
String phone = "";
String email = "";
String city = "";
String address = "";
double grandTotal = 0;
int quantity = 1;
double price = 0;

if(qtyStr != null && !qtyStr.equals("")){
    quantity = Integer.parseInt(qtyStr);
}

if(priceStr != null && !priceStr.equals("")){
    price = Double.parseDouble(priceStr);
}

if(isBuyNow){
    grandTotal = price * quantity;
}

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    PreparedStatement cps = con.prepareStatement(
        "SELECT * FROM customers WHERE email=?"
    );
    cps.setString(1, customer);

    ResultSet crs = cps.executeQuery();

    if(crs.next()){
        fullName = crs.getString("full_name");
        phone = crs.getString("phone");
        email = crs.getString("email");
        city = crs.getString("city");
        address = crs.getString("address");
    }

    if(!isBuyNow){
        for(int i=0; i<selectedItems.length; i++){
            PreparedStatement ps = con.prepareStatement(
                "SELECT total FROM cart WHERE id=? AND username=?"
            );
            ps.setInt(1, Integer.parseInt(selectedItems[i]));
            ps.setString(2, customer);

            ResultSet rs = ps.executeQuery();

            if(rs.next()){
                grandTotal += rs.getDouble("total");
            }
        }
    }

    con.close();

}catch(Exception e){
    out.println(e);
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>
        body{
            background:#f4f7fb;
            font-family:Arial,sans-serif;
        }

        .checkout-box, .summary-box{
            background:white;
            padding:30px;
            margin-top:40px;
            border-radius:20px;
            box-shadow:0 5px 20px rgba(0,0,0,0.10);
        }

        .btn-orange{
            background:#ff6b35;
            border:none;
            color:white;
        }

        .btn-orange:hover{
            background:#e85d2a;
            color:white;
        }

        .product-img{
            width:70px;
            height:70px;
            object-fit:cover;
            border-radius:10px;
            margin-right:10px;
        }
    </style>
</head>

<body>

<%@ include file="customer-navbar.jsp" %>

<div class="container">

    <div class="row">

        <div class="col-md-8">

            <div class="checkout-box">

                <h3>Delivery Details</h3>

                <form action="place-order.jsp" method="post">

                    <input type="hidden" name="total_amount" value="<%= grandTotal %>">

                    <% if(isBuyNow){ %>

                        <input type="hidden" name="buy_now" value="yes">
                        <input type="hidden" name="product_name" value="<%= productName %>">
                        <input type="hidden" name="price" value="<%= price %>">
                        <input type="hidden" name="quantity" value="<%= quantity %>">
                        <input type="hidden" name="image" value="<%= image %>">

                    <% } else { %>

                        <% for(int i=0; i<selectedItems.length; i++){ %>
                            <input type="hidden" name="selected_item" value="<%= selectedItems[i] %>">
                        <% } %>

                    <% } %>

                    <div class="row">

                        <div class="col-md-6 mb-3">
                            <label>Full Name</label>
                            <input type="text"
                                   name="full_name"
                                   class="form-control"
                                   value="<%= fullName %>"
                                   required>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label>Mobile Number</label>
                            <input type="text"
                                   name="phone"
                                   class="form-control"
                                   value="<%= phone %>"
                                   required>
                        </div>

                    </div>

                    <div class="mb-3">
                        <label>Email Address</label>
                        <input type="email"
                               name="email"
                               class="form-control"
                               value="<%= email %>"
                               readonly>
                    </div>

                    <div class="mb-3">
                        <label>Delivery Address</label>
                        <textarea name="address"
                                  id="address"
                                  class="form-control"
                                  rows="4"
                                  required><%= address %></textarea>

                        <button type="button"
                                class="btn btn-primary btn-sm mt-2"
                                onclick="getCurrentLocation()">
                            <i class="bi bi-geo-alt-fill"></i> Use Current Location
                        </button>
                    </div>

                    <div class="row">

                        <div class="col-md-6 mb-3">
                            <label>City</label>
                            <input type="text"
                                   name="city"
                                   class="form-control"
                                   value="<%= city %>"
                                   required>
                        </div>

                       

                    </div>

                    <div class="mb-3">
                        <label>Payment Method</label>

                        <select name="payment_method"
                                id="paymentMethod"
                                class="form-control"
                                onchange="showPaymentBox()"
                                required>

                            <option value="">Select Payment</option>
                            <option value="COD">Cash On Delivery</option>
                            <option value="UPI">UPI / GPay / PhonePe</option>
                            <option value="Card">Debit / Credit Card</option>
                        </select>

                        <div id="upiBox" style="display:none; margin-top:15px;">
                            <label>UPI ID</label>
                            <input type="text"
                                   name="upi_id"
                                   class="form-control"
                                   placeholder="example@okaxis">
                        </div>

                        <div id="cardBox" style="display:none; margin-top:15px;">
                            <label>Card Number</label>
                            <input type="text"
                                   name="card_number"
                                   class="form-control"
                                   placeholder="XXXX XXXX XXXX XXXX">

                            <label class="mt-2">Expiry Date</label>
                            <input type="month"
                                   name="expiry"
                                   class="form-control">

                            <label class="mt-2">CVV</label>
                            <input type="password"
                                   name="cvv"
                                   class="form-control"
                                   placeholder="123">
                        </div>
                    </div>

                    <button type="submit" class="btn btn-orange">
                        Place Order
                    </button>

                </form>

            </div>

        </div>

        <div class="col-md-4">

            <div class="summary-box">

                <h4>Order Summary</h4>
                <hr>

                <% if(isBuyNow){ %>

                    <div class="d-flex align-items-center mb-3">
                        <img src="<%= image %>" class="product-img">

                        <div>
                            <b><%= productName %></b><br>
                            Qty: <%= quantity %><br>
                            ₹<%= grandTotal %>
                        </div>
                    </div>

                <% } else { %>

                    <%
                    try{
                        Class.forName("com.mysql.cj.jdbc.Driver");

                        Connection con = DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/garments",
                            "root",
                            ""
                        );

                        for(int i=0; i<selectedItems.length; i++){

                            PreparedStatement ps = con.prepareStatement(
                                "SELECT product_name, quantity, total FROM cart WHERE id=? AND username=?"
                            );

                            ps.setInt(1, Integer.parseInt(selectedItems[i]));
                            ps.setString(2, customer);

                            ResultSet rs = ps.executeQuery();

                            if(rs.next()){
                    %>

                    <p>
                        <%= rs.getString("product_name") %>
                        x <%= rs.getInt("quantity") %>
                        <span class="float-end">
                            ₹<%= rs.getDouble("total") %>
                        </span>
                    </p>

                    <%
                            }
                        }

                        con.close();

                    }catch(Exception e){
                        out.println(e);
                    }
                    %>

                <% } %>

                <hr>

                <p>
                    Delivery Charges
                    <span class="float-end text-success">Free</span>
                </p>

                <p>
                    Discount
                    <span class="float-end text-success">₹0</span>
                </p>

                <hr>

                <h5>
                    Total Amount
                    <span class="float-end">
                        ₹<%= grandTotal %>
                    </span>
                </h5>

            </div>

        </div>

    </div>

</div>

<script>
function showPaymentBox(){
    var method = document.getElementById("paymentMethod").value;

    document.getElementById("upiBox").style.display = "none";
    document.getElementById("cardBox").style.display = "none";

    if(method === "UPI"){
        document.getElementById("upiBox").style.display = "block";
    }

    if(method === "Card"){
        document.getElementById("cardBox").style.display = "block";
    }
}

function getCurrentLocation(){
    if(navigator.geolocation){
        navigator.geolocation.getCurrentPosition(function(position){
            document.getElementById("address").value =
                "Current Location: Latitude " + position.coords.latitude +
                ", Longitude " + position.coords.longitude;
        });
    }else{
        alert("Location not supported");
    }
}
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>