<%-- 
    Document   : order-success
    Created on : Jun 11, 2026, 11:37:22 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Order Success</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container text-center mt-5">

    <div class="card p-5 shadow">

        <h1 class="text-success">Order Placed Successfully!</h1>

        <p>Your order has been placed and is currently pending.</p>

        <a href="products.jsp" class="btn btn-primary">
            Continue Shopping
        </a>

        <a href="customer-dashboard.jsp" class="btn btn-success">
            Go To Dashboard
        </a>

    </div>

</div>

</body>
</html>
