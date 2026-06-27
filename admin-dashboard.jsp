<%-- 
    Document   : Admin
--%>

<%
    String admin = (String) session.getAttribute("admin");

    if (admin == null) {
        response.sendRedirect("Admin.jsp");
        return;
    }
%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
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

        .sidebar a:hover{
            background:#ff6b35;
            color:white;
        }

        .sidebar a:hover i{
            color:white;
        }

        .main-content{
            margin-left:260px;
            padding:30px;
        }

        .topbar,
        .dashboard-card,
        .section-box{
            background:white;
            border-radius:18px;
            box-shadow:0 4px 15px rgba(0,0,0,0.08);
        }

        .topbar{
            padding:20px 25px;
            margin-bottom:25px;
        }

        .topbar h2{
            color:#111827;
            font-weight:bold;
        }

        .dashboard-card{
            padding:25px;
            text-align:center;
            transition:0.3s;
        }

        .dashboard-card:hover{
            transform:translateY(-8px);
        }

        .dashboard-card i{
            font-size:35px;
            color:#ff6b35;
        }

        .dashboard-card h3{
            color:#111827;
            font-weight:bold;
            margin-top:10px;
        }

        .section-box{
            padding:25px;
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

        .bulk-img{
            width:70px;
            height:70px;
            object-fit:cover;
            border-radius:10px;
        }

        @media(max-width:768px){
            .sidebar{
                position:relative;
                width:100%;
                height:auto;
            }

            .main-content{
                margin-left:0;
            }
        }
    </style>
</head>

<body>

<div class="sidebar">

    <div class="text-center mb-4">
        <img src="img/logo.png" alt="Logo">
        <h4>Automated Garments</h4>
        <small>Admin Panel</small>
    </div>

    <a href="index.jsp"><i class="bi bi-house-fill"></i>Home</a>
    <a href="#dashboard"><i class="bi bi-speedometer2"></i>Dashboard</a>
    <a href="Admin-Product-Management.jsp"><i class="bi bi-bag-fill"></i>Products</a>
    <a href="admin-bulk-products.jsp"><i class="bi bi-box-seam-fill"></i>Bulk Products</a>
    <a href="#categories"><i class="bi bi-grid-fill"></i>Categories</a>
    <a href="Admin-Stock-Management.jsp"><i class="bi bi-box-seam-fill"></i>Stock</a>
    <a href="Admin-Offer-Management.jsp"><i class="bi bi-gift-fill"></i>Offers</a>
    <a href="Admin-Order-Management.jsp"><i class="bi bi-cart-check-fill"></i>Orders</a>
    <a href="Admin-Customer-Management.jsp"><i class="bi bi-people-fill"></i>Customers</a>
    <a href="Admin-Wholesaler-Management.jsp"><i class="bi bi-building-fill"></i>Wholesalers</a>
    
    <a href="#reports"><i class="bi bi-bar-chart-fill"></i>Reports</a>

    <a href="index.jsp" onclick="return confirm('Are you sure you want to logout?')">
        <i class="bi bi-box-arrow-right"></i>Logout
    </a>

</div>

<div class="main-content">

<%
    int dashTotalProducts = 0;
    int dashBulkProducts = 0;
    int dashTotalOrders = 0;
    int dashTotalCustomers = 0;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/garments",
            "root",
            ""
        );

        Statement st = con.createStatement();

        ResultSet rs1 = st.executeQuery("SELECT COUNT(*) FROM products");
        if (rs1.next()) dashTotalProducts = rs1.getInt(1);

        ResultSet rsBulk = st.executeQuery("SELECT COUNT(*) FROM bulk_products");
        if (rsBulk.next()) dashBulkProducts = rsBulk.getInt(1);

        ResultSet rs2 = st.executeQuery("SELECT COUNT(*) FROM orders");
        if (rs2.next()) dashTotalOrders = rs2.getInt(1);

        ResultSet rs3 = st.executeQuery("SELECT COUNT(*) FROM customers");
        if (rs3.next()) dashTotalCustomers = rs3.getInt(1);

        con.close();

    } catch (Exception e) {
        out.println(e);
    }
%>

<div class="topbar" id="dashboard">
    <h2>Admin Dashboard</h2>
    <p class="text-muted mb-0">
        Manage products, bulk products, orders, customers, wholesalers and reports
    </p>
</div>

<div class="row g-4">

    <div class="col-md-3">
        <div class="dashboard-card">
            <i class="bi bi-bag-fill"></i>
            <h3><%= dashTotalProducts %></h3>
            <p>Total Products</p>
        </div>
    </div>

    <div class="col-md-3">
        <div class="dashboard-card">
            <i class="bi bi-box-seam-fill"></i>
            <h3><%= dashBulkProducts %></h3>
            <p>Bulk Products</p>
        </div>
    </div>

    <div class="col-md-3">
        <div class="dashboard-card">
            <i class="bi bi-cart-check-fill"></i>
            <h3><%= dashTotalOrders %></h3>
            <p>Total Orders</p>
        </div>
    </div>

    <div class="col-md-3">
        <div class="dashboard-card">
            <i class="bi bi-people-fill"></i>
            <h3><%= dashTotalCustomers %></h3>
            <p>Customers</p>
        </div>
    </div>

</div>


<div class="section-box" id="categories">

    <h3 class="section-title">Category Management</h3>

    <form action="add-category-action.jsp" method="post">

        <div class="row">

            <div class="col-md-8">
                <input type="text"
                       name="category_name"
                       class="form-control"
                       placeholder="Enter Category Name"
                       required>
            </div>

            <div class="col-md-4">
                <button type="submit"
                        class="btn btn-orange w-100">
                    Add Category
                </button>
            </div>

        </div>

    </form>

    <table class="table table-bordered mt-4">

        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Category Name</th>
                <th>Action</th>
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
            ResultSet rs = st.executeQuery("SELECT * FROM categories");

            while (rs.next()) {
        %>

            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("category_name") %></td>
                <td>
                    <a href="edit-category.jsp?id=<%= rs.getInt("id") %>"
                       class="btn btn-success btn-sm">
                        Edit
                    </a>
                </td>
            </tr>

        <%
            }

            con.close();

        } catch (Exception e) {
            out.println(e);
        }
        %>

        </tbody>
    </table>

</div>

<%
    double totalRevenue = 0;
    int totalOrdersReport = 0;
    int deliveredOrdersReport = 0;
    int pendingOrdersReport = 0;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/garments",
            "root",
            ""
        );

        Statement st = con.createStatement();

        ResultSet rs1 = st.executeQuery("SELECT SUM(total_amount) FROM orders");
        if (rs1.next()) totalRevenue = rs1.getDouble(1);

        ResultSet rs2 = st.executeQuery("SELECT COUNT(*) FROM orders");
        if (rs2.next()) totalOrdersReport = rs2.getInt(1);

        ResultSet rs3 = st.executeQuery("SELECT COUNT(*) FROM orders WHERE order_status='Delivered'");
        if (rs3.next()) deliveredOrdersReport = rs3.getInt(1);

        ResultSet rs4 = st.executeQuery("SELECT COUNT(*) FROM orders WHERE order_status='Pending'");
        if (rs4.next()) pendingOrdersReport = rs4.getInt(1);

        con.close();

    } catch (Exception e) {
        out.println(e);
    }
%>


<div class="section-box" id="reports">

    <h3 class="section-title">Reports & Sales Analytics</h3>

    <div class="row g-4">

        <div class="col-md-3">
            <div class="dashboard-card">
                <h3>₹<%= totalRevenue %></h3>
                <p>Total Revenue</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="dashboard-card">
                <h3><%= totalOrdersReport %></h3>
                <p>Total Orders</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="dashboard-card">
                <h3><%= deliveredOrdersReport %></h3>
                <p>Delivered Orders</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="dashboard-card">
                <h3><%= pendingOrdersReport %></h3>
                <p>Pending Orders</p>
            </div>
        </div>

    </div>

</div>

</div>

</body>
</html>