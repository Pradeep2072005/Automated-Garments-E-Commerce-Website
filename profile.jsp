<%-- 
    Document   : profile
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String email = (String) session.getAttribute("customer");

if(email == null){
    response.sendRedirect("customer-login.jsp");
    return;
}

String customerName = email;
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Profile</title>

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

        .profile-card{
            background:white;
            border-radius:18px;
            padding:30px;
            box-shadow:0 5px 20px rgba(0,0,0,0.12);
        }

        .profile-title{
            color:#ff6b35;
            font-weight:bold;
        }

        footer{
            background:#111827;
            color:white;
            text-align:center;
            padding:18px;
            margin-top:60px;
        }
    </style>
</head>

<body>

<%
try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection conName = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    PreparedStatement psName = conName.prepareStatement(
        "SELECT full_name FROM customers WHERE email=?"
    );

    psName.setString(1, email);

    ResultSet rsName = psName.executeQuery();

    if(rsName.next()){
        customerName = rsName.getString("full_name");
    }

    conName.close();

}catch(Exception e){}
%>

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
                <a class="nav-link" href="products.jsp">
                    <i class="bi bi-bag-fill"></i> Products
                </a>
            </li>


            <li class="nav-item">
                <div class="dropdown">
                    <a class="nav-link dropdown-toggle text-white"
                       href="#"
                       role="button"
                       data-bs-toggle="dropdown"
                       aria-expanded="false">

                        <i class="bi bi-person-circle"></i>
                        <%= customerName %>
                    </a>

                    <ul class="dropdown-menu dropdown-menu-end">

                        <li>
                            <a class="dropdown-item active" href="profile.jsp">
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
                            <a class="dropdown-item" href="feedback.jsp">
                                <i class="bi bi-chat-left-text"></i> Feedback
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
            </li>

        </ul>

    </div>
</nav>

<div class="container mt-5">

    <h2 class="profile-title mb-4">
        <i class="bi bi-person-circle"></i> My Profile
    </h2>

<%
try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM customers WHERE email=?"
    );

    ps.setString(1, email);

    ResultSet rs = ps.executeQuery();

    if(rs.next()){
%>

    <div class="profile-card">

        <h4 class="mb-3">
            <i class="bi bi-person-fill"></i>
            <%= rs.getString("full_name") %>
        </h4>

        <p>
            <b>Email:</b>
            <%= rs.getString("email") %>
        </p>

        <p>
            <b>Phone:</b>
            <%= rs.getString("phone") %>
        </p>

        <p>
            <b>City:</b>
            <%= rs.getString("city") %>
        </p>

        <p>
            <b>Address:</b>
            <%= rs.getString("address") %>
        </p>

        <a href="products.jsp" class="btn btn-primary">
            <i class="bi bi-arrow-left"></i> Back
        </a>

    </div>

<%
    }else{
        out.println("<div class='alert alert-warning'>Profile not found</div>");
    }

    con.close();

}catch(Exception e){
    out.println(e);
}
%>

</div>

<footer>
    <p>© 2026 Automated Garments E-Commerce</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>