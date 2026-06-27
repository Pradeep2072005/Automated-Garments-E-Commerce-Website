<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String wholesaler = (String) session.getAttribute("wholesaler");

if(wholesaler == null){
    response.sendRedirect("wholesaler-login.jsp");
    return;
}

/* Remove Product */
String removeId = request.getParameter("remove_id");

if(removeId != null){
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/garments",
            "root",
            ""
        );

        PreparedStatement ps = con.prepareStatement(
            "DELETE FROM wholesaler_cart WHERE id=? AND wholesaler_email=?"
        );

        ps.setInt(1, Integer.parseInt(removeId));
        ps.setString(2, wholesaler);

        ps.executeUpdate();

        ps.close();
        con.close();

        response.sendRedirect("wholesaler-cart.jsp");
        return;

    }catch(Exception e){
        out.println(e);
    }
}

/* Quantity Update */
String updateId = request.getParameter("update_id");
String action = request.getParameter("action");

if(updateId != null && action != null){

    try{
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/garments",
            "root",
            ""
        );

        PreparedStatement ps1 = con.prepareStatement(
            "SELECT quantity, price FROM wholesaler_cart WHERE id=? AND wholesaler_email=?"
        );

        ps1.setInt(1, Integer.parseInt(updateId));
        ps1.setString(2, wholesaler);

        ResultSet rsQty = ps1.executeQuery();

        if(rsQty.next()){

            int qty = rsQty.getInt("quantity");
            double price = rsQty.getDouble("price");

            if(action.equals("plus")){
                qty++;
            }else if(action.equals("minus")){
                qty--;
            }

            if(qty <= 0){
                PreparedStatement del = con.prepareStatement(
                    "DELETE FROM wholesaler_cart WHERE id=? AND wholesaler_email=?"
                );

                del.setInt(1, Integer.parseInt(updateId));
                del.setString(2, wholesaler);

                del.executeUpdate();
                del.close();

            }else{
                double total = qty * price;

                PreparedStatement upd = con.prepareStatement(
                    "UPDATE wholesaler_cart SET quantity=?, total=? WHERE id=? AND wholesaler_email=?"
                );

                upd.setInt(1, qty);
                upd.setDouble(2, total);
                upd.setInt(3, Integer.parseInt(updateId));
                upd.setString(4, wholesaler);

                upd.executeUpdate();
                upd.close();
            }
        }

        rsQty.close();
        ps1.close();
        con.close();

        response.sendRedirect("wholesaler-cart.jsp");
        return;

    }catch(Exception e){
        out.println(e);
    }
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Wholesaler Cart</title>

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

        .cart-box{
            background:white;
            padding:30px;
            margin-top:40px;
            border-radius:20px;
            box-shadow:0 5px 20px rgba(0,0,0,0.10);
        }

        .cart-img{
            width:90px;
            height:90px;
            object-fit:cover;
            border-radius:12px;
        }

        .price{
            color:#198754;
            font-weight:bold;
        }

        .qty-box{
            display:flex;
            align-items:center;
            gap:6px;
        }

        .qty-input{
            width:55px;
            text-align:center;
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

        <a class="navbar-brand d-flex align-items-center" href="wholesaler-dashboard.jsp">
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
                            <a class="dropdown-item active" href="wholesaler-cart.jsp">
                                <i class="bi bi-cart"></i> My Cart
                            </a>
                        </li>

                        <li>
                            <a class="dropdown-item" href="wholesaler-dashboard.jsp#orders">
                                <i class="bi bi-box-seam"></i> My Orders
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

<div class="container">

    <div class="cart-box">

        <h3>
            <i class="bi bi-cart-fill"></i> My Cart
        </h3>

        <table class="table table-hover mt-4">

            <thead class="table-dark">
                <tr>
                    <th>S.No</th>
                    <th>Product</th>
                    <th>Details</th>
                    <th>Qty</th>
                    <th>Price</th>
                    <th>Total</th>
                    <th>Buy</th>
                    <th>Remove</th>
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
                    "SELECT * FROM wholesaler_cart WHERE wholesaler_email=? ORDER BY id ASC"
                );

                ps.setString(1, wholesaler);

                ResultSet rs = ps.executeQuery();

                boolean found = false;
                int sno = 1;

                while(rs.next()){
                    found = true;

                    int id = rs.getInt("id");
                    String productName = rs.getString("product_name");
                    String image = rs.getString("image");
                    int quantity = rs.getInt("quantity");
                    double price = rs.getDouble("price");
                    double total = rs.getDouble("total");
            %>

                <tr>
                    <td><%= sno++ %></td>

                    <td>
                        <img src="<%= image %>" class="cart-img">
                    </td>

                    <td>
                        <b><%= productName %></b><br>
                        <span class="text-muted">Ready for Bulk Order</span>
                    </td>

                    <td>
                        <div class="qty-box">

                            <a href="wholesaler-cart.jsp?update_id=<%= id %>&action=minus"
                               class="btn btn-sm btn-outline-danger">
                                -
                            </a>

                            <input type="text"
                                   class="form-control qty-input"
                                   value="<%= quantity %>"
                                   readonly>

                            <a href="wholesaler-cart.jsp?update_id=<%= id %>&action=plus"
                               class="btn btn-sm btn-outline-success">
                                +
                            </a>

                        </div>
                    </td>

                    <td>₹<%= price %></td>

                    <td class="price">₹<%= total %></td>

                    <td>
                        <form action="bulk-order.jsp" method="post">

                            <input type="hidden"
                                   name="product_name"
                                   value="<%= productName %>">

                            <input type="hidden"
                                   name="price"
                                   value="<%= price %>">

                            <input type="hidden"
                                   name="min_quantity"
                                   value="<%= quantity %>">

                            <button type="submit"
                                    class="btn btn-success btn-sm">
                                <i class="bi bi-bag-check-fill"></i> Buy
                            </button>

                        </form>
                    </td>

                    <td>
                        <a href="wholesaler-cart.jsp?remove_id=<%= id %>"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Remove this product?')">
                            <i class="bi bi-trash-fill"></i> Remove
                        </a>
                    </td>
                </tr>

            <%
                }

                if(!found){
            %>

                <tr>
                    <td colspan="8" class="text-center text-muted">
                        Your cart is empty.
                    </td>
                </tr>

            <%
                }

                rs.close();
                ps.close();
                con.close();

            }catch(Exception e){
            %>

                <tr>
                    <td colspan="8" class="text-center text-danger">
                        Error: <%= e.getMessage() %>
                    </td>
                </tr>

            <%
            }
            %>

            </tbody>

        </table>

        <a href="Available-Products.jsp" class="btn btn-secondary">
            Continue Shopping
        </a>

    </div>

</div>

<footer>
    <p>© 2026 Automated Garments E-Commerce | Wholesaler Panel</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>