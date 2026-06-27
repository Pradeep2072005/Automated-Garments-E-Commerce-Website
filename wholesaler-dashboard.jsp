<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String wholesaler = (String)session.getAttribute("wholesaler");

if(wholesaler == null){
    response.sendRedirect("wholesaler-login.jsp");
    return;
}

int totalProducts = 0;
int myOrders = 0;
int pendingOrders = 0;
int deliveredOrders = 0;

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    Statement st = con.createStatement();

    ResultSet r1 = st.executeQuery("SELECT COUNT(*) FROM products");
    if(r1.next()) totalProducts = r1.getInt(1);

    PreparedStatement p2 = con.prepareStatement(
        "SELECT COUNT(*) FROM bulk_orders WHERE wholesaler_username=?"
    );
    p2.setString(1, wholesaler);
    ResultSet r2 = p2.executeQuery();
    if(r2.next()) myOrders = r2.getInt(1);

    PreparedStatement p3 = con.prepareStatement(
        "SELECT COUNT(*) FROM bulk_orders WHERE wholesaler_username=? AND order_status='Pending'"
    );
    p3.setString(1, wholesaler);
    ResultSet r3 = p3.executeQuery();
    if(r3.next()) pendingOrders = r3.getInt(1);

    PreparedStatement p4 = con.prepareStatement(
        "SELECT COUNT(*) FROM bulk_orders WHERE wholesaler_username=? AND order_status='Delivered'"
    );
    p4.setString(1, wholesaler);
    ResultSet r4 = p4.executeQuery();
    if(r4.next()) deliveredOrders = r4.getInt(1);

    con.close();

}catch(Exception e){
    out.println(e);
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Wholesaler Dashboard</title>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>
        body{
            background:#f4f7fb;
            font-family:Arial, sans-serif;
        }

        .navbar-brand img{
            border-radius:50%;
            background:white;
            padding:2px;
        }

        .navbar{
            box-shadow:0 2px 10px rgba(0,0,0,0.3);
        }

        .section-box{
            background:white;
            border-radius:18px;
            box-shadow:0 5px 20px rgba(0,0,0,0.08);
            padding:25px;
            margin-top:30px;
            overflow-x:auto;
        }

        .section-title{
            font-weight:bold;
            margin-bottom:20px;
            color:#ff6b35;
        }

        .table-dark th{
            background:#111827 !important;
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
                <small class="text-light">Wholesaler Panel</small>
            </div>
        </a>

        <ul class="navbar-nav ms-auto d-flex flex-row gap-3 align-items-center">

            <li class="nav-item">
                <a class="nav-link" href="index.jsp">
                    <i class="bi bi-house-door-fill"></i> Home
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="Available-Products.jsp">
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
                                <i class="bi bi-cart-plus"></i> Cart
                            </a>
                        </li>

                        <li>
                            <a class="dropdown-item" href="#orders">
                                <i class="bi bi-box-seam"></i> My Orders
                            </a>
                        </li>

                        <li>
                            <a class="dropdown-item" href="#tracking">
                                <i class="bi bi-truck"></i> Track Order
                            </a>
                        </li>

                        <li><hr class="dropdown-divider"></li>

                        <li>
                            <a class="dropdown-item text-danger"
                               href="wholesaler-logout.jsp"
                               onclick="return confirm('Are you sure you want to logout?')">
                                <i class="bi bi-box-arrow-right"></i> Logout
                            </a>
                        </li>

                    </ul>
                </div>
            </li>

        </ul>

    </div>
</nav>

<div class="container">

    <div class="section-box" id="orders">

        <h3 class="section-title">
            <i class="bi bi-box-seam-fill"></i> My Bulk Orders
        </h3>

        <table class="table table-hover">
            <thead class="table-dark">
                <tr>
                    <th>S.No</th>
                    <th>Order ID</th>
                    <th>Product</th>
                    <th>Quantity</th>
                    <th>Total Amount</th>
                    <th>Payment</th>
                    <th>Status</th>
                    <th>Date</th>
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

                PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM bulk_orders WHERE wholesaler_username=? ORDER BY id ASC"
                );

                ps.setString(1, wholesaler);

                ResultSet rs = ps.executeQuery();

                boolean found = false;
                int sno = 1;

                while(rs.next()){
                    found = true;
            %>

                <tr>
                    <td><%= sno++ %></td>
                    <td>BO<%= rs.getInt("id") %></td>
                    <td><%= rs.getString("product_name") %></td>
                    <td><%= rs.getInt("quantity") %></td>
                    <td>Rs.<%= rs.getDouble("total_amount") %></td>
                    <td><%= rs.getString("payment_method") %></td>
                    <td>
                        <span class="badge bg-warning text-dark">
                            <%= rs.getString("order_status") %>
                        </span>
                    </td>
                    <td><%= rs.getString("order_date") %></td>
                </tr>

            <%
                }

                if(!found){
            %>

                <tr>
                    <td colspan="8" class="text-center text-muted">
                        No bulk orders found.
                    </td>
                </tr>

            <%
                }

                rs.close();
                ps.close();
                con.close();

            }catch(Exception e){
                out.println(e);
            }
            %>

            </tbody>
        </table>

    </div>

    <div class="section-box" id="tracking">

        <h3 class="section-title">
            <i class="bi bi-truck"></i> Track Order
        </h3>

        <table class="table table-hover">
            <thead class="table-dark">
                <tr>
                    <th>S.No</th>
                    <th>Order ID</th>
                    <th>Product</th>
                    <th>Status</th>
                    <th>Order Date</th>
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

                PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM bulk_orders WHERE wholesaler_username=? ORDER BY id ASC"
                );

                ps.setString(1, wholesaler);

                ResultSet rs = ps.executeQuery();

                boolean trackFound = false;
                int trackSno = 1;

                while(rs.next()){
                    trackFound = true;
            %>

                <tr>
                    <td><%= trackSno++ %></td>
                    <td>BO<%= rs.getInt("id") %></td>
                    <td><%= rs.getString("product_name") %></td>
                    <td>
                        <span class="badge bg-info text-dark">
                            <%= rs.getString("order_status") %>
                        </span>
                    </td>
                    <td><%= rs.getString("order_date") %></td>
                </tr>

            <%
                }

                if(!trackFound){
            %>

                <tr>
                    <td colspan="5" class="text-center text-muted">
                        No tracking details found.
                    </td>
                </tr>

            <%
                }

                rs.close();
                ps.close();
                con.close();

            }catch(Exception e){
                out.println(e);
            }
            %>

            </tbody>
        </table>

    </div>

</div>

<footer>
    <p>© 2026 Automated Garments E-Commerce | Wholesaler Panel</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>