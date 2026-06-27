<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String wholesaler = (String) session.getAttribute("wholesaler");

if(wholesaler == null){
    response.sendRedirect("wholesaler-login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Bulk Products</title>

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

        .navbar-brand img{
            border-radius:50%;
            background:white;
            padding:2px;
        }

        .navbar{
            box-shadow:0 2px 10px rgba(0,0,0,0.3);
        }

        .hero{
            background:linear-gradient(rgba(0,0,0,.55),rgba(0,0,0,.55)),
                url("img/product-shop.jpg");
            background-size:cover;
            background-position:center;
            color:white;
            padding:70px 20px;
            text-align:center;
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

        .btn-orange{
            background:#ff6b35;
            border:none;
            color:white;
        }

        .btn-orange:hover{
            background:#e85d2a;
            color:white;
        }

        .min-box{
            background:#fff3cd;
            padding:8px;
            border-radius:8px;
            color:#856404;
            font-weight:bold;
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

        <a class="navbar-brand d-flex align-items-center" href="wholesaler-dashboard.jsp">
            <img src="img/logo.png" width="70" height="70" class="me-2">

            <div>
                <h5 class="mb-0 text-white fw-bold">AUTOMATED GARMENTS</h5>
                <small class="text-light">Wholesaler Panel</small>
            </div>
        </a>

        <ul class="navbar-nav ms-auto d-flex flex-row gap-3 align-items-center">

              <li class="nav-item">
                <a class="nav-link " href="index.jsp">
                    <i class="bi bi-house-door-fill"></i> Home
                </a>
            </li>


            <li class="nav-item">
                <a class="nav-link " href="Available-Products.jsp">
                    <i class="bi bi-box-seam-fill"></i> Bulk Products
                </a>
            </li>

            

            <li class="nav-item">
                <div class="dropdown">
                    <a class="nav-link dropdown-toggle text-white"
                       href="#"
                       role="button"
                       data-bs-toggle="dropdown">

                        <i class="bi bi-person-circle"></i>
                        <%= wholesaler %>
                    </a>

                    <ul class="dropdown-menu dropdown-menu-end">

                        


                        <li>
                            <a class="dropdown-item" href="wholesaler-cart.jsp">
                                <i class="bi bi-cart"></i> My Cart
                            </a>
                        </li>

                        <li>
                            <a class="dropdown-item" href="wholesaler-dashboard.jsp#orders">
                                <i class="bi bi-bag-check"></i> My Orders
                            </a>
                        </li>

                        <li><hr class="dropdown-divider"></li>

                        <li>
                            <a class="dropdown-item text-danger" href="wholesaler-logout.jsp">
                                <i class="bi bi-box-arrow-right"></i> Logout
                            </a>
                        </li>

                    </ul>
                </div>
            </li>

        </ul>

    </div>
</nav>

<section class="hero">
    <h1>Bulk Products</h1>
    <p>Admin uploaded bulk products for wholesalers</p>
</section>

<div class="container mt-5">

    <div class="row g-4">

        <%
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/garments",
                "root",
                ""
            );

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM bulk_products ORDER BY id DESC");

            boolean found = false;

            while(rs.next()){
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

                    <p class="min-box">
                        Minimum Order Quantity:
                        <%= rs.getInt("min_quantity") %>
                    </p>

                    <!-- Add To Cart: cart page-ku pogum -->
                    <form action="wholesaler-add-cart.jsp" method="post">

                        <input type="hidden" name="product_name"
                               value="<%= rs.getString("product_name") %>">

                        <input type="hidden" name="price"
                               value="<%= rs.getDouble("price") %>">

                        <input type="hidden" name="image"
                               value="<%= rs.getString("image") %>">

                        <input type="hidden" name="quantity"
                               value="<%= rs.getInt("min_quantity") %>">

                        <button type="submit"
                                class="btn btn-orange w-100">
                            <i class="bi bi-cart-plus"></i> Add To Cart
                        </button>

                    </form>

                    <a href="bulk-order.jsp?product_name=<%= java.net.URLEncoder.encode(rs.getString("product_name"), "UTF-8") %>&price=<%= rs.getDouble("price") %>&min_quantity=<%= rs.getInt("min_quantity") %>"
   class="btn btn-success w-100 mt-2">

    <i class="bi bi-cart-check-fill"></i>
    Buy Now

</a>

                </div>

            </div>
        </div>

        <%
            }

            if(!found){
        %>

        <div class="col-12">
            <div class="alert alert-warning text-center">
                No bulk products available.
            </div>
        </div>

        <%
            }

            con.close();

        }catch(Exception e){
            out.println(e);
        }
        %>

    </div>

</div>

<footer>
    <p>© 2026 Automated Garments E-Commerce | Wholesaler Panel</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>