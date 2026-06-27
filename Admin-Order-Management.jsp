<%-- 
    Document   : Admin-Order-Management
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Order Management</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>
        body{
            background:#f5f6fa;
            font-family:Arial, sans-serif;
        }

        .sidebar{
            width:260px;
            height:100vh;
            position:fixed;
            background:#111827;
            color:white;
            padding:20px 15px;
            overflow-y:auto;
            left:0;
            top:0;
        }

        .sidebar img{
            width:80px;
            height:80px;
            border-radius:50%;
            background:white;
            padding:5px;
        }

        .sidebar h4{
            color:#ff6b35;
            font-weight:bold;
            margin-top:10px;
        }

        .sidebar a{
            display:block;
            color:#d1d5db;
            text-decoration:none;
            padding:13px 18px;
            margin:8px 0;
            border-radius:12px;
            font-weight:500;
        }

        .sidebar a i{
            margin-right:10px;
            color:#ff6b35;
        }

        .sidebar a:hover,
        .sidebar a.active{
            background:#ff6b35;
            color:white;
        }

        .sidebar a:hover i,
        .sidebar a.active i{
            color:white;
        }

        .main-content{
            margin-left:260px;
            padding:30px;
        }

        .topbar{
            background:white;
            padding:20px 25px;
            border-radius:18px;
            box-shadow:0 4px 15px rgba(0,0,0,0.08);
            margin-bottom:25px;
        }

        .topbar h2{
            color:#111827;
            font-weight:bold;
        }

        .section-box{
            background:white;
            padding:25px;
            border-radius:18px;
            box-shadow:0 4px 15px rgba(0,0,0,0.08);
            margin-top:30px;
        }

        .section-title{
            color:#ff6b35;
            font-weight:bold;
            margin-bottom:20px;
        }

        .btn-orange{
            background:#ff6b35;
            border:none;
            color:white;
            border-radius:10px;
        }

        .btn-orange:hover{
            background:#e85a24;
            color:white;
        }

        .table-dark th{
            background:#111827 !important;
        }

        @media(max-width:768px){
            .sidebar{
                position:relative;
                width:100%;
                height:auto;
            }

            .main-content{
                margin-left:0;
                padding:15px;
            }
        }
    </style>
</head>

<body>

<!-- Sidebar Start -->
<div class="sidebar">

    <div class="text-center mb-4">
        <img src="img/logo.png" alt="Logo">
        <h4>Automated Garments</h4>
        <small>Admin Panel</small>
    </div>

    <a href="index.jsp">
        <i class="bi bi-house-fill"></i>Home
    </a>

    <a href="admin-dashboard.jsp">
        <i class="bi bi-speedometer2"></i>Dashboard
    </a>

    <a href="Admin-Product-Management.jsp">
        <i class="bi bi-bag-fill"></i>Products
    </a>

    <a href="admin-bulk-products.jsp">
        <i class="bi bi-box-seam-fill"></i>Bulk Products
    </a>

    <a href="Admin-Stock-Management.jsp">
        <i class="bi bi-box-seam-fill"></i>Stock
    </a>

    <a href="Admin-Offer-Management.jsp">
        <i class="bi bi-gift-fill"></i>Offers
    </a>

    <a href="Admin-Order-Management.jsp" class="active">
        <i class="bi bi-cart-check-fill"></i>Orders
    </a>

    <a href="Admin-Customer-Management.jsp">
        <i class="bi bi-people-fill"></i>Customers
    </a>

    <a href="Admin-Wholesaler-Management.jsp">
        <i class="bi bi-building-fill"></i>Wholesalers
    </a>
    <a href="admin-dashboard.jsp"><i class="bi bi-bar-chart-fill"></i>Reports</a>

    <a href="index.jsp" onclick="return confirm('Are you sure you want to logout?')">
        <i class="bi bi-box-arrow-right"></i>Logout
    </a>

</div>
<!-- Sidebar End -->

<!-- Main Content Start -->
<div class="main-content">

    <div class="topbar">
        <h2><i class="bi bi-cart-check-fill"></i> Admin Order Management</h2>
        <p class="mb-0">Manage customer orders and bulk orders</p>
    </div>

    <!-- Customer Orders -->
    <div class="section-box" id="orders">
        <h3 class="section-title">Order Management</h3>

        <div class="table-responsive">
            <table class="table table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>Order ID</th>
                        <th>Customer</th>
                        <th>Product</th>
                        <th>Qty</th>
                        <th>Total</th>
                        <th>Payment</th>
                        <th>Status</th>
                        <th>Update</th>
                    </tr>
                </thead>

                <tbody>
                <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");

                        Connection con = DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/garments",
                            "root",
                            ""
                        );

                        Statement st = con.createStatement();

                        ResultSet rs = st.executeQuery(
                            "SELECT * FROM orders ORDER BY id ASC"
                        );

                        while (rs.next()) {
                %>

                  <tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("full_name") %></td>
    <td><%= rs.getString("product_name") %></td>
    <td><%= rs.getInt("quantity") %></td>
    <td>Rs.<%= rs.getDouble("total_amount") %></td>
    <td><%= rs.getString("payment_method") %></td>

    <td>
        <span class="badge bg-warning text-dark">
            <%= rs.getString("order_status") %>
        </span>
    </td>

    <td>
        <form action="update-order-status.jsp" method="post">
            <input type="hidden" name="id" value="<%= rs.getInt("id") %>">

            <select name="order_status" class="form-control mb-2">
                <option value="Pending">Pending</option>
                <option value="Processing">Processing</option>
                <option value="Shipped">Shipped</option>
                <option value="Delivered">Delivered</option>
                <option value="Cancelled">Cancelled</option>
            </select>

            <button type="submit" class="btn btn-orange btn-sm">
                Update
            </button>
        </form>
    </td>
</tr>
                <%
                        }

                        con.close();

                    } catch (Exception e) {
                        out.println("<tr><td colspan='8' class='text-danger'>" + e + "</td></tr>");
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Bulk Orders -->
    <div class="section-box" id="bulkorders">
        <h3 class="section-title">Bulk Orders Management</h3>

        <div class="table-responsive">
            <table class="table table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>Order ID</th>
                        <th>Wholesaler</th>
                        <th>Product</th>
                        <th>Quantity</th>
                        <th>Total Amount</th>
                        <th>Payment</th>
                        <th>Address</th>
                        <th>Status</th>
                        <th>Update</th>
                    </tr>
                </thead>

                <tbody>
                <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");

                        Connection con = DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/garments",
                            "root",
                            ""
                        );

                        Statement st = con.createStatement();

                        ResultSet rs = st.executeQuery(
                            "SELECT * FROM bulk_orders ORDER BY id ASC"
                        );

                        while (rs.next()) {
                %>

                    <tr>
                        <td><%= rs.getInt("id") %></td>
                        <td><%= rs.getString("wholesaler_username") %></td>
                        <td><%= rs.getString("product_name") %></td>
                        <td><%= rs.getInt("quantity") %></td>
                        <td>Rs.<%= rs.getDouble("total_amount") %></td>
                        <td><%= rs.getString("payment_method") %></td>
                        <td><%= rs.getString("address") %></td>

                        <td>
                            <span class="badge bg-warning text-dark">
                                <%= rs.getString("order_status") %>
                            </span>
                        </td>

                        <td>
                            <form action="update-bulk-order-status.jsp" method="post">

                                <input type="hidden" name="id" value="<%= rs.getInt("id") %>">

                                <select name="order_status" class="form-control mb-2">
                                    <option value="Pending">Pending</option>
                                    <option value="Processing">Processing</option>
                                    <option value="Shipped">Shipped</option>
                                    <option value="Delivered">Delivered</option>
                                    <option value="Cancelled">Cancelled</option>
                                </select>

                                <button type="submit" class="btn btn-orange btn-sm">
                                    Update
                                </button>

                            </form>
                        </td>
                    </tr>

                <%
                        }

                        con.close();

                    } catch (Exception e) {
                        out.println("<tr><td colspan='9' class='text-danger'>" + e + "</td></tr>");
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>

</div>
</body>
</html>