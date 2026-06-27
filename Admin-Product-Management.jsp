<%-- 
    Document   : Admin-Product-Management
    Created on : Jun 16, 2026, 11:10:48 AM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Product Management</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>
        body{
            background:#f5f6fa;
            font-family:Arial,sans-serif;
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
            margin-bottom:5px;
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

        .table-dark th{
            background:#111827 !important;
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

        .product-img{
            width:90px;
            height:90px;
            object-fit:cover;
            border-radius:10px;
            border:1px solid #ddd;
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

<div class="sidebar">

    <div class="text-center mb-4">
        <img src="img/logo.png" alt="Logo">
        <h4>Automated Garments</h4>
        <small>Admin Panel</small>
    </div>

    <a href="index.jsp"><i class="bi bi-house-fill"></i>Home</a>
    <a href="admin-dashboard.jsp"><i class="bi bi-speedometer2"></i>Dashboard</a>
    <a href="Admin-Product-Management.jsp" class="active"><i class="bi bi-bag-fill"></i>Products</a>
    <a href="admin-bulk-products.jsp"><i class="bi bi-box-seam-fill"></i>Bulk Products</a>
    <a href="Admin-Stock-Management.jsp"><i class="bi bi-box-seam-fill"></i>Stock</a>
    <a href="Admin-Offer-Management.jsp"><i class="bi bi-gift-fill"></i>Offers</a>
    <a href="Admin-Order-Management.jsp"><i class="bi bi-cart-check-fill"></i>Orders</a>
    <a href="Admin-Customer-Management.jsp"><i class="bi bi-people-fill"></i>Customers</a>
    <a href="Admin-Wholesaler-Management.jsp"><i class="bi bi-building-fill"></i>Wholesalers</a>
    <a href="admin-dashboard.jsp"><i class="bi bi-bar-chart-fill"></i>Reports</a>

    <a href="index.jsp" onclick="return confirm('Are you sure you want to logout?')">
        <i class="bi bi-box-arrow-right"></i>Logout
    </a>

</div>

<div class="main-content">

    <div class="topbar">
        <h2><i class="bi bi-bag-fill"></i> Product Management</h2>
        <p class="mb-0">Add, view, edit and delete products</p>
    </div>

    <div class="section-box">
        <h3 class="section-title">Add New Product</h3>

        <form action="add-product-action.jsp" method="post" enctype="multipart/form-data">

            <div class="row">

                <div class="col-md-6 mb-3">
                    <input type="text"
                           name="product_name"
                           class="form-control"
                           placeholder="Product Name"
                           required>
                </div>

                <div class="col-md-6 mb-3">
                    <select name="category" class="form-control" required>
                        <option value="">Select Category</option>
                        <option value="Men">Men</option>
                        <option value="Women">Women</option>
                        <option value="Kids">Kids</option>
                    </select>
                </div>

                <div class="col-md-6 mb-3">
                    <input type="number"
                           name="price"
                           class="form-control"
                           placeholder="Price"
                           step="0.01"
                           required>
                </div>

                <div class="col-md-6 mb-3">
                    <input type="number"
                           name="stock"
                           class="form-control"
                           placeholder="Stock Quantity"
                           required>
                </div>

                <div class="col-md-6 mb-3">
                    <input type="file"
                           name="image"
                           class="form-control"
                           accept="image/*"
                           required>
                </div>

                <div class="col-md-6 mb-3">
                    <input type="text"
                           name="description"
                           class="form-control"
                           placeholder="Product Description"
                           required>
                </div>

            </div>

            <button type="submit" class="btn btn-orange">
                Add Product
            </button>

        </form>
    </div>

    <div class="section-box">
        <h3 class="section-title">Product List</h3>

        <div class="table-responsive">

            <table class="table table-hover">

                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Image</th>
                        <th>Product Name</th>
                        <th>Category</th>
                        <th>Price</th>
                        <th>Stock</th>
                        <th>Description</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>

                <%
                    try{
                        Class.forName("com.mysql.cj.jdbc.Driver");

                        Connection con = DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/garments",
                            "root",
                            ""
                        );

                        Statement st = con.createStatement();

                        ResultSet rs = st.executeQuery(
                            "SELECT * FROM products ORDER BY id ASC"
                        );

                        while(rs.next()){

                            String imagePath = rs.getString("image");

                            if(imagePath == null || imagePath.trim().equals("")){
                                imagePath = "img/no-image.png";
                            }
                %>

                    <tr>
                        <td>P<%= rs.getInt("id") %></td>

                        <td>
                            <img src="<%= imagePath %>"
                                 class="product-img"
                                 alt="Product Image">
                            <br>
                            <small><%= imagePath %></small>
                        </td>

                        <td><%= rs.getString("product_name") %></td>
                        <td><%= rs.getString("category") %></td>
                        <td>Rs.<%= rs.getDouble("price") %></td>
                        <td><%= rs.getInt("stock") %></td>
                        <td><%= rs.getString("description") %></td>

                        <td>
                            <a href="edit-product.jsp?id=<%= rs.getInt("id") %>"
                               class="btn btn-success btn-sm">
                                Edit
                            </a>

                            <a href="delete-product.jsp?id=<%= rs.getInt("id") %>"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Delete this product?')">
                                Delete
                            </a>
                        </td>
                    </tr>

                <%
                        }

                        con.close();

                    }catch(Exception e){
                        out.println("<tr><td colspan='8' class='text-danger'>" + e + "</td></tr>");
                    }
                %>

                </tbody>

            </table>

        </div>
    </div>

</div>

</body>
</html>