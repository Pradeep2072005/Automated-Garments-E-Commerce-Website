<%-- 
    Document   : index
    Created on : Jun 4, 2026, 2:48:40 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Home Page</title>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <link rel="stylesheet"
              href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        <style>

            .hero{
                min-height:80vh;
                display:flex;
                align-items:center;
                padding:0 8%;
                background:linear-gradient(rgba(0,0,0,.55),rgba(0,0,0,.55)),url(img/chat.png);
                background-size:cover;
                background-position:center;
            }
            .navbar-brand img{
                border-radius:50%;
                background:white;
                padding:2px;
            }

            .navbar{
                box-shadow:0 2px 10px rgba(0,0,0,0.3);
            }


            .card{
                border:none;
                box-shadow:0 4px 15px rgba(0,0,0,0.2);
                border-radius:15px;
                overflow:hidden;
            }
            .card-img-top{
                height:300px;
                object-fit:cover;
            }
            .card-title{
                font-weight:bold;
                font-family:Georgia;
            }
            .card-text{
                color:green;
                font-weight:bold;
            }
            .card{
                transition:0.4s;
            }

            .card:hover{
                transform:translateY(-10px);
                box-shadow:0 10px 25px rgba(0,0,0,0.3);
            }
            .btn-primary{
                transition:0.3s;
            }

            .btn-primary:hover{
                background-color:#198754;
                transform:scale(1.05);
            }



            #about{
                padding:60px 0;
            }

            .about-img{
                border-radius:20px;
                box-shadow:0 5px 20px rgba(0,0,0,0.25);
            }

            #about h2{
                font-family:Georgia;
                color:#222;
            }

            #about p{
                font-size:17px;
                line-height:1.8;
                color:#555;
            }


            .user-card{
                border:none;
                border-radius:20px;
                transition:0.4s;
                box-shadow:0 4px 15px rgba(0,0,0,0.15);
            }

            .user-card:hover{
                transform:translateY(-10px);
                box-shadow:0 10px 25px rgba(0,0,0,0.3);
            }

            .user-icon{
                width:100px;
                height:100px;
                object-fit:contain;
            }

            .user-card h4{
                font-weight:bold;
            }

            .user-card p{
                color:#666;
            }
        </style>
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
            <div class="container">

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

                <ul class="navbar-nav ms-auto d-flex flex-row gap-3">

                    <ul class="navbar-nav ms-auto d-flex flex-row gap-3">
                        <li class="nav-item">
                            <a class="nav-link" href="index.jsp">
                                <i class="bi bi-house-door-fill"></i> Home
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#about">
                                <i class="bi bi-info-circle-fill"></i> About
                            </a>
                        </li>

                        <li class="nav-item">
                            <a class="nav-link" href="products.jsp">
                                <i class="bi bi-bag-fill"></i> Products
                            </a>
                        </li>


                        <li class="nav-item">
                            <a class="nav-link" href="#users">
                                <i class="bi bi-person-circle"></i> Login/Register
                            </a>
                        </li>
                    </ul>
                </ul>
            </div>
        </nav>

        <div class="bg-light text-dark p-2 fw-bold">
            <marquee>
                🎉 Flat 50% OFF on Men's Wear |
                🛍️ Buy 2 Get 1 Free on Women's Kurtis |
                👕 Kids Wear Starting from ₹299 |
                🚚 Free Delivery Above ₹999
            </marquee>
        </div>

        <div class=" hero">
            <div class="row align-items-center">

                <div class="col-md-6">
                    <h1 class="text-light " style="font-family: Times New Roman"><b>Online Garments Shopping Website</b></h1>
                    <h4 class="text-light " style="font-family: Times New Roman">Customers can view products, order online, make payment and track delivery.</h4>
                </div>
            </div>
        </div>

        <section class="container my-5" id="products">

            <h2 class="text-center fw-bold mb-4">Shop by Category</h2>

            <div class="row">

                <div class="col-md-4 mb-4">
                    <div class="card category-card" onclick="showMensProducts()">
                        <img src="img/men.jpg" class="card-img-top">
                        <div class="card-body text-center">
                            <h4>Men's Wear</h4>
                            <p>Shirts, T-Shirts, Jeans</p>
                        </div>
                    </div>
                </div>

                <div class="col-md-4 mb-4">
                    <div class="card category-card">
                        <img src="img/women.jpg" class="card-img-top">
                        <div class="card-body text-center">
                            <h4>Women's Wear</h4>
                            <p>Kurtis, Sarees, Tops</p>
                        </div>
                    </div>
                </div>

                <div class="col-md-4 mb-4">
                    <div class="card category-card">
                        <img src="img/kids.jpg" class="card-img-top">
                        <div class="card-body text-center">
                            <h4>Kids Wear</h4>
                            <p>Frocks, T-Shirts, Shorts</p>
                        </div>
                    </div>
                </div>

                <center><a href="products.jsp"><button class="btn btn-primary">
                            View Products
                        </button></a></center>
            </div>
        </section>

        <section class="container my-5" id="offers">

            <h2 class="text-center fw-bold mb-4" style="font-family: Times New Roman">
                🔥 Special Offers 🔥
            </h2>

            <div class="row">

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
                                "SELECT * FROM offers ORDER BY id DESC"
                        );

                        while (rs.next()) {
                %>

                <div class="col-md-4 mb-3">
                    <div class="card text-white text-center p-4"
                         style="background:#ff6b35; border-radius:18px;">

                        <h3><%= rs.getString("discount")%></h3>

                        <h5><%= rs.getString("offer_title")%></h5>

                        <p><%= rs.getString("description")%></p>

                        <p>
                            Category:
                            <b><%= rs.getString("category")%></b>
                        </p>

                        <p>
                            Valid Till:
                            <b><%
                                String date = rs.getString("valid_till");

                                String displayDate = "";

                                if (date != null) {
                                    String[] d = date.split("-");
                                    displayDate = d[2] + "-" + d[1] + "-" + d[0];
                                }
                                %>

                                <td><%= displayDate%></b>
                        </p>

                        <a href="products.jsp" class="btn btn-light">
                            Shop Now
                        </a>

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

        </section>


        <section class="container my-5" id="about">

            <div class="row align-items-center">

                <div class="col-md-6 mb-4">
                    <img src="img/about.jpg" class="img-fluid about-img" alt="About Garments">
                </div>

                <div class="col-md-6">
                    <h2 class="fw-bold mb-3">About Automated Garments</h2>

                    <p>
                        Automated Garments is an online e-commerce website
                        developed for garment shopping. Customers can view
                        products, place orders, make online payments and track
                        their delivery status easily.
                    </p>

                    <p>
                        This system also supports wholesalers to place bulk
                        orders after admin approval. Admin can manage products,
                        prices, offers, orders and generate reports.
                    </p>

                    <button class="btn btn-primary"
                            data-bs-toggle="modal"
                            data-bs-target="#aboutModal">
                        Read More
                    </button>
                </div>

            </div>
        </section>

        <div class="modal fade" id="aboutModal">
            <div class="modal-dialog modal-xl">
                <div class="modal-content">

                    <div class="modal-header">
                        <h3>About Automated Garments</h3>
                        <button type="button"
                                class="btn-close"
                                data-bs-dismiss="modal">
                        </button>
                    </div>

                    <div class="modal-body">

                        <div class="container">

                            <!-- Main About Image -->

                            <div class="text-center mb-4">
                                <img src="img/about-ab.jpg"
                                     class="img-fluid rounded shadow"
                                     width="500">
                            </div>

                            <h2 class="fw-bold mb-3 text-center">
                                About Automated Garments
                            </h2>

                            <p>
                                Automated Garments is a modern online clothing shopping platform
                                designed to provide customers with a simple, secure, and convenient
                                shopping experience. Our website offers a wide range of garments for
                                Men, Women, and Kids, including shirts, t-shirts, jeans, kurtis,
                                sarees, tops, frocks, and more.
                            </p>

                            <!-- Men's, Women's, Kids Images -->

                            <div class="row my-4">

                                <div class="col-md-4 text-center">
                                    <img src="img/mens-collection.jpg"
                                         class="img-fluid rounded shadow">
                                    <h5 class="mt-2">Men's Collection</h5>
                                </div>

                                <div class="col-md-4 text-center">
                                    <img src="img/womens-collection.jpg"
                                         class="img-fluid rounded shadow">
                                    <h5 class="mt-2">Women's Collection</h5>
                                </div>

                                <div class="col-md-4 text-center">
                                    <img src="img/kids-collection.jpg"
                                         class="img-fluid rounded shadow">
                                    <h5 class="mt-2">Kids Collection</h5>
                                </div>

                            </div>

                            <p>
                                Customers can easily browse products, add items to their cart,
                                place orders, make secure online payments, and track delivery
                                status in real time. The platform is designed with a user-friendly
                                interface that makes online shopping fast and hassle-free.
                            </p>

                            <!-- Delivery Image -->

                            <div class="text-center my-4">
                                <img src="img/ab-deli.jpg"
                                     class="img-fluid rounded shadow"
                                     width="500">
                                <h5 class="mt-2">Fast & Secure Delivery</h5>
                            </div>

                            <p>
                                In addition to retail customers, our system also supports
                                wholesalers who can place bulk orders after receiving approval
                                from the administrator. This feature helps garment businesses
                                manage large-scale purchases efficiently.
                            </p>

                            <p>
                                The admin panel provides complete control over products,
                                categories, stock management, offers, customer orders,
                                wholesalers, and sales reports. This automation reduces
                                manual work and improves overall business efficiency.
                            </p>

                            <!-- Admin Dashboard Image -->

                            <div class="text-center my-4">
                                <img src="img/ab-mang.jpg"
                                     class="img-fluid rounded shadow"
                                     width="500">
                                <h5 class="mt-2">Admin Management System</h5>
                            </div>

                            <p>
                                Our mission is to deliver high-quality fashion products at
                                affordable prices while ensuring customer satisfaction through
                                secure transactions, fast delivery, and reliable service.
                            </p>

                        </div>

                    </div>

                </div>
            </div>
        </div>

        <section class="container my-5" id="users">

            <h2 class="text-center fw-bold mb-5">
                Choose User Type
            </h2>

            <div class="row">

                <!-- admin -->

                <div class="col-md-4 mb-4">

                    <div class="card user-card text-center">

                        <div class="card-body">

                            <img src="img/admin.jpg"
                                 class="user-icon">
                            <h4 class="mt-3">Admin</h4>

                            <p>
                                Manage products, offers,
                                wholesalers and reports.
                            </p>



                            <a href="Admin.jsp"><button class="btn btn-primary">
                                    Continue
                                </button></a>

                        </div>

                    </div>

                </div>

                <!-- Wholesaler -->

                <div class="col-md-4 mb-4">

                    <div class="card user-card text-center">

                        <div class="card-body">

                            <img src="img/whole.jpg"
                                 class="user-icon">

                            <h4 class="mt-3">Wholesaler</h4>

                            <p>
                                Place bulk orders after admin
                                approval and manage purchases.
                            </p>

                            <a href="wholesalar-reg.jsp"><button class="btn btn-primary">
                                    Continue
                                </button></a>

                        </div>

                    </div>

                </div>

                <!-- customer -->

                <div class="col-md-4 mb-4">

                    <div class="card user-card text-center">

                        <div class="card-body">

                            <img src="img/customer.jpg"
                                 class="user-icon">

                            <h4 class="mt-3">Customer</h4>

                            <p>
                                Browse products, place orders,
                                make payments and track delivery.
                            </p>

                            <a href="customer-register.jsp"<button class="btn btn-primary">
                                    Continue
                                </button></a>

                        </div>

                    </div>

                </div>

            </div>

        </section>

        <footer class="bg-dark text-light pt-5 pb-3 mt-5">

            <div class="container">

                <div class="row">

                    <!-- Company -->

                    <div class="col-md-4 mb-3">
                        <h4>Automated Garments</h4>
                        <p>
                            Online garments shopping website for customers,
                            wholesalers and admin management.
                        </p>
                    </div>

                    <!-- Quick Links -->

                    <div class="col-md-4 mb-3">
                        <h4>Quick Links</h4>

                        <ul class="list-unstyled">
                            <li><a href="index.jsp" class="text-light text-decoration-none">Home</a></li>
                            <li><a href="#about" class="text-light text-decoration-none">About</a></li>
                            <li><a href="products.jsp" class="text-light text-decoration-none">Products</a></li>
                            <li><a href="#users" class="text-light text-decoration-none">Users</a></li>
                        </ul>
                    </div>

                    <!-- Contact -->

                    <div class="col-md-4 mb-3">
                        <h4>Contact Us</h4>

                        <p>📍 Salem, Tamil Nadu</p>
                        <p>📞 +91 9876543210</p>
                        <p>📧 automatedgarments@gmail.com</p>
                    </div>

                </div>

                <hr class="bg-light">

                <div class="text-center">
                    <p class="mb-0">
                        © <span id="year"></span> Automated Garments | All Rights Reserved
                    </p>
                </div>

            </div>

        </footer>
        <script>
            document.getElementById("year").innerHTML = new Date().getFullYear();
        </script>
    </body>
</html>
