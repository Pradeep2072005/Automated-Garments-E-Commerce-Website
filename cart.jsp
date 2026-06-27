<%@ page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String customer = (String) session.getAttribute("customer");

if(customer == null){
    response.sendRedirect("customer-login.jsp");
    return;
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
            "SELECT quantity, price FROM cart WHERE id=? AND username=?"
        );

        ps1.setInt(1, Integer.parseInt(updateId));
        ps1.setString(2, customer);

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
                    "DELETE FROM cart WHERE id=? AND username=?"
                );
                del.setInt(1, Integer.parseInt(updateId));
                del.setString(2, customer);
                del.executeUpdate();
            }else{
                double total = qty * price;

                PreparedStatement upd = con.prepareStatement(
                    "UPDATE cart SET quantity=?, total=? WHERE id=? AND username=?"
                );

                upd.setInt(1, qty);
                upd.setDouble(2, total);
                upd.setInt(3, Integer.parseInt(updateId));
                upd.setString(4, customer);
                upd.executeUpdate();
            }
        }

        con.close();

        response.sendRedirect("cart.jsp");
        return;

    }catch(Exception e){
        out.println(e);
    }
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Cart</title>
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
    </style>
</head>

<body>

<%@ include file="customer-navbar.jsp" %>

<div class="container">

    <div class="cart-box">

        <h3>My Cart</h3>

        <form action="checkout.jsp" method="post">

            <table class="table table-hover mt-4">

                <thead class="table-dark">
                    <tr>
                        <th>Select</th>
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
                        "SELECT * FROM cart WHERE username=?"
                    );

                    ps.setString(1, customer);

                    ResultSet rs = ps.executeQuery();

                    boolean found = false;

                    while(rs.next()){
                        found = true;

                        int id = rs.getInt("id");
                        String productName = rs.getString("product_name");
                        String image = rs.getString("image");
                        int quantity = rs.getInt("quantity");
                        double price = rs.getDouble("price");
                        double total = price * quantity;
                %>

                    <tr>
                        <td>
                            <input type="checkbox"
                                   name="selected_item"
                                   value="<%= id %>">
                        </td>

                        <td>
                            <img src="<%= image %>" class="cart-img">
                        </td>

                        <td>
                            <b><%= productName %></b><br>
                            <span class="text-muted">Ready to Order</span>
                        </td>

                        <td>
                            <div class="qty-box">
                                <a href="cart.jsp?update_id=<%= id %>&action=minus"
                                   class="btn btn-sm btn-outline-danger">
                                    -
                                </a>

                                <input type="text"
                                       class="form-control qty-input"
                                       value="<%= quantity %>"
                                       readonly>

                                <a href="cart.jsp?update_id=<%= id %>&action=plus"
                                   class="btn btn-sm btn-outline-success">
                                    +
                                </a>
                            </div>
                        </td>

                        <td>₹<%= price %></td>

                        <td class="price">₹<%= total %></td>

                        <td>
                            <a href="checkout.jsp?selected_item=<%= id %>"
                               class="btn btn-success btn-sm">
                                Buy
                            </a>
                        </td>

                        <td>
                            <a href="remove-cart.jsp?id=<%= id %>"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Remove this product?')">
                                Remove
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

                    con.close();

                }catch(Exception e){
                    out.println(e);
                }
                %>

                </tbody>
            </table>

            <a href="products.jsp" class="btn btn-secondary">
                Continue Shopping
            </a>

            <button type="submit"
                    class="btn btn-orange"
                    onclick="return checkSelected()">
                Buy Selected Items
            </button>

        </form>

    </div>

</div>

<script>
function checkSelected(){
    var items = document.querySelectorAll('input[name="selected_item"]:checked');

    if(items.length === 0){
        alert("Please select at least one item");
        return false;
    }

    return true;
}
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>