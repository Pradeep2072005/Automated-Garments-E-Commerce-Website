<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String customer = (String) session.getAttribute("customer");
    String customerName = (String) session.getAttribute("customer_name");

    String search = request.getParameter("search");
    String category = request.getParameter("category");

    if (search == null) search = "";
    if (category == null) category = "";
%>

<!DOCTYPE html>
<html>
<head>
    <title>Products Page</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>
        body{
            background:#f4f7fb;
            font-family:Arial,sans-serif;
        }

        .hero{
            background:linear-gradient(rgba(0,0,0,0.55),rgba(0,0,0,0.55)),
                url("img/product-shop.jpg");
            background-size:cover;
            background-position:center;
            color:white;
            padding:80px 20px;
            text-align:center;
        }

        .navbar-brand img{
            border-radius:50%;
            background:white;
            padding:2px;
        }

        .navbar{
            box-shadow:0 2px 10px rgba(0,0,0,0.3);
        }

        .section-title{
            margin:40px 0 20px;
            font-weight:bold;
            color:#111827;
        }

        .product-card{
            border:none;
            border-radius:18px;
            overflow:hidden;
            box-shadow:0 5px 20px rgba(0,0,0,0.12);
            transition:0.3s;
            height:100%;
        }

        .product-card:hover{
            transform:translateY(-6px);
        }

        .product-card img{
            height:260px;
            object-fit:cover;
        }

        .filter-box{
            background:white;
            padding:20px;
            border-radius:18px;
            box-shadow:0 5px 20px rgba(0,0,0,0.10);
            margin-bottom:25px;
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

        <a class="navbar-brand d-flex align-items-center" href="index.jsp">
            <img src="img/logo.png" width="70" height="70" class="me-2">

            <div>
                <h5 class="mb-0 text-white fw-bold">AUTOMATED GARMENTS</h5>
                <small class="text-light">E-Commerce</small>
            </div>
        </a>

        <ul class="navbar-nav ms-auto d-flex flex-row gap-3 align-items-center">

            <li class="nav-item">
                <a class="nav-link" href="index.jsp">
                    <i class="bi bi-house-door-fill"></i> Home
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="product.jsp">
                    <i class="bi bi-bag-fill"></i> Products
                </a>
            </li>

            <li class="nav-item">
                <% if(customer == null){ %>

                    <a class="nav-link" href="customer-login.jsp">
                        <i class="bi bi-person-circle"></i> Login/Register
                    </a>

                <% } else { %>

                    <div class="dropdown">
                        <a class="nav-link dropdown-toggle text-white"
                           href="#"
                           role="button"
                           data-bs-toggle="dropdown">

                            <i class="bi bi-person-circle"></i>
                            <%= customerName %>
                        </a>

                        <ul class="dropdown-menu dropdown-menu-end">

                            <li>
                                <a class="dropdown-item" href="profile.jsp">
                                    <i class="bi bi-person"></i> My Profile
                                </a>
                            </li>

                            <li>
                                <a class="dropdown-item" href="cart.jsp">
                                    <i class="bi bi-cart"></i> My Cart
                                </a>
                            </li>

                            <li>
                                <a class="dropdown-item" href="my-orders.jsp">
                                    <i class="bi bi-bag-check"></i> My Orders
                                </a>
                            </li>

                            <li>
                                <a class="dropdown-item" href="checkout.jsp">
                                    <i class="bi bi-credit-card"></i> Checkout
                                </a>
                            </li>

                         

                            <li><hr class="dropdown-divider"></li>

                            <li>
                                <a class="dropdown-item text-danger" href="logout.jsp">
                                    <i class="bi bi-box-arrow-right"></i> Logout
                                </a>
                            </li>

                        </ul>
                    </div>

                <% } %>
            </li>

        </ul>

    </div>
</nav>

<section class="hero">
    <h1>Shop Garments Online</h1>
    <p>Men's Wear | Women's Wear | Kids Wear</p>
</section>

<div class="container">

    <h2 class="section-title">All Products</h2>

    <div class="filter-box">
        <form method="get" action="products.jsp">
            <div class="row">

                <div class="col-md-5 mb-2">
                    <input type="text"
                           name="search"
                           class="form-control"
                           placeholder="Search product name"
                           value="<%= search %>">
                </div>

                <div class="col-md-4 mb-2">
                    <select name="category" class="form-control">
                        <option value="">All Categories</option>
                        <option value="Men" <%= category.equals("Men") ? "selected" : "" %>>Men</option>
                        <option value="Women" <%= category.equals("Women") ? "selected" : "" %>>Women</option>
                        <option value="Kids" <%= category.equals("Kids") ? "selected" : "" %>>Kids</option>
                    </select>
                </div>

                <div class="col-md-3 mb-2">
                    <button type="submit" class="btn btn-orange w-100">
                        Search
                    </button>
                </div>

            </div>
        </form>
    </div>

    <div class="row g-4">

        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");

                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/garments",
                    "root",
                    ""
                );

                String sql = "SELECT * FROM products WHERE product_name LIKE ?";

                if (!category.equals("")) {
                    sql += " AND category=?";
                }

                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, "%" + search + "%");

                if (!category.equals("")) {
                    ps.setString(2, category);
                }

                ResultSet rs = ps.executeQuery();

                boolean found = false;

                while (rs.next()) {
                    found = true;
        %>

        <div class="col-md-4 mb-4">
            <div class="card product-card">

                <img src="<%= rs.getString("image") %>" class="card-img-top">

                <div class="card-body">

                    <h5><%= rs.getString("product_name") %></h5>

                    <p class="text-muted">
                        <%= rs.getString("description") %>
                    </p>

                    <p>
                        Category:
                        <b><%= rs.getString("category") %></b>
                    </p>

                    <h4 class="text-success">
                        Rs.<%= rs.getDouble("price") %>
                    </h4>

                    <p>
                        Stock:
                        <b><%= rs.getInt("stock") %></b>
                    </p>

                    <% if(customer == null){ %>

                        <button type="button"
                                class="btn btn-orange w-100"
                                onclick="alert('Please login first')">
                            Add To Cart
                        </button>

                        <button type="button"
                                class="btn btn-success w-100 mt-2"
                                onclick="alert('Please login first')">
                            Buy Now
                        </button>

                    <% } else { %>

                        <!-- Add To Cart mattum cart/add-cart ku pogum -->
                        <form action="add-cart.jsp" method="post">
                            <input type="hidden" name="product_name" value="<%= rs.getString("product_name") %>">
                            <input type="hidden" name="price" value="<%= rs.getDouble("price") %>">
                            <input type="hidden" name="image" value="<%= rs.getString("image") %>">
                            <input type="hidden" name="quantity" value="1">

                            <button type="submit" class="btn btn-orange w-100">
                                Add To Cart
                            </button>
                        </form>

                        <!-- Buy Now direct-a checkout.jsp ku mattum pogum -->
                        <form action="checkout.jsp" method="post">
                            <input type="hidden" name="buy_now" value="yes">
                            <input type="hidden" name="product_name" value="<%= rs.getString("product_name") %>">
                            <input type="hidden" name="price" value="<%= rs.getDouble("price") %>">
                            <input type="hidden" name="image" value="<%= rs.getString("image") %>">
                            <input type="hidden" name="quantity" value="1">

                            <button type="submit" class="btn btn-success w-100 mt-2">
                                Buy Now
                            </button>
                        </form>

                    <% } %>

                </div>
            </div>
        </div>

        <%
                }

                if (!found) {
        %>

        <div class="col-12">
            <div class="alert alert-warning text-center">
                No products found.
            </div>
        </div>

        <%
                }

                con.close();

            } catch (Exception e) {
                out.println(e);
            }
        %>

    </div>
</div>

<footer>
    <p>© 2026 Automated Garments E-Commerce</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>