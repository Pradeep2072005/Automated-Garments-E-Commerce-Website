<%-- 
    Document   : invoice
    Created on : Jun 12, 2026, 4:33:37 PM
    Author     : DELL
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String customer = (String) session.getAttribute("customer");

if(customer == null){
    response.sendRedirect("customer-login.jsp");
    return;
}

int id = Integer.parseInt(request.getParameter("id"));

String product = "";
int quantity = 0;
double total = 0;
String payment = "";
String status = "";
String date = "";

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM orders WHERE id=? AND customer_name=?"
    );

    ps.setInt(1, id);
    ps.setString(2, customer);

    ResultSet rs = ps.executeQuery();

    if(rs.next()){
        product = rs.getString("product_name");
        quantity = rs.getInt("quantity");
        total = rs.getDouble("total_amount");
        payment = rs.getString("payment_method");
        status = rs.getString("order_status");
        date = rs.getString("order_date");
    }

    con.close();

}catch(Exception e){
    out.println(e);
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Invoice</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        .invoice-box{
            background:white;
            padding:35px;
            margin-top:50px;
            border-radius:18px;
            box-shadow:0 5px 20px rgba(0,0,0,0.10);
        }

        @media print{
            .no-print{
                display:none;
            }
        }
    </style>
</head>

<body class="bg-light">

<div class="container">

    <div class="invoice-box">

        <h2 class="text-center">Automated Garments</h2>
        <p class="text-center">Customer Invoice</p>

        <hr>

        <p><b>Order ID:</b> ORD<%= id %></p>
        <p><b>Customer:</b> <%= customer %></p>
        <p><b>Date:</b> <%= date %></p>

        <table class="table table-bordered mt-4">
            <thead class="table-dark">
                <tr>
                    <th>Product</th>
                    <th>Quantity</th>
                    <th>Total Amount</th>
                    <th>Payment</th>
                    <th>Status</th>
                </tr>
            </thead>

            <tbody>
                <tr>
                    <td><%= product %></td>
                    <td><%= quantity %></td>
                    <td>Rs.<%= total %></td>
                    <td><%= payment %></td>
                    <td><%= status %></td>
                </tr>
            </tbody>
        </table>

        <h4 class="text-end">
            Grand Total: Rs.<%= total %>
        </h4>

        <div class="text-center mt-4 no-print">
            <button onclick="window.print()" class="btn btn-success">
                Print Invoice
            </button>

            <a href="customer-dashboard.jsp#orders" class="btn btn-dark">
                Back
            </a>
        </div>

    </div>

</div>

</body>
</html>