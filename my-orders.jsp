<%@page import="java.sql.*"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String customer = (String) session.getAttribute("customer");
String customerName = (String) session.getAttribute("customer_name");

if(customer == null){
    response.sendRedirect("customer-login.jsp");
    return;
}

if(customerName == null){
    customerName = customer;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Orders</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>
        body{
            background:#f4f7fb;
            font-family:Arial,sans-serif;
        }

        .order-card{
            background:white;
            border-radius:18px;
            padding:25px;
            box-shadow:0 5px 20px rgba(0,0,0,0.12);
            margin-bottom:25px;
        }

        .badge-status{
            font-size:14px;
            padding:8px 12px;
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

<%@ include file="customer-navbar.jsp" %>

<div class="container mt-5">

    <h2 class="fw-bold mb-4">
        <i class="bi bi-bag-check-fill"></i> My Orders
    </h2>

    <div class="order-card">


        <div class="table-responsive">

            <table class="table table-hover align-middle">

                <thead class="table-dark">
                    <tr>
                        <th>S.No</th>
                        <th>Order ID</th>
                        <th>Product</th>
                        <th>Quantity</th>
                        <th>Total Amount</th>
                        <th>Payment</th>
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
                        "SELECT * FROM orders WHERE customer_id=? ORDER BY id ASC"
                    );

                    ps.setString(1, customer);

                    ResultSet rs = ps.executeQuery();

                    boolean found = false;
                    int sno = 1;

                    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy hh:mm a");

                    while(rs.next()){
                        found = true;

                        String status = rs.getString("order_status");

                        if(status == null || status.trim().equals("")){
                            status = "Pending";
                        }

                        Timestamp orderDate = rs.getTimestamp("order_date");
                        String formattedDate = "";

                        if(orderDate != null){
                            formattedDate = sdf.format(orderDate);
                        }
                %>

                    <tr>
                        <td><%= sno++ %></td>

                        <td>ORD<%= rs.getInt("id") %></td>

                        <td><%= rs.getString("product_name") %></td>

                        <td><%= rs.getInt("quantity") %></td>

                        <td>₹<%= rs.getDouble("total_amount") %></td>

                        <td><%= rs.getString("payment_method") %></td>

                        <td>
                            <%
                            if(status.equalsIgnoreCase("Pending")){
                            %>
                                <span class="badge bg-warning text-dark badge-status">
                                    Pending
                                </span>
                            <%
                            }else if(status.equalsIgnoreCase("Shipped")){
                            %>
                                <span class="badge bg-primary badge-status">
                                    Shipped
                                </span>
                            <%
                            }else if(status.equalsIgnoreCase("Delivered")){
                            %>
                                <span class="badge bg-success badge-status">
                                    Delivered
                                </span>
                            <%
                            }else if(status.equalsIgnoreCase("Cancelled")){
                            %>
                                <span class="badge bg-danger badge-status">
                                    Cancelled
                                </span>
                            <%
                            }else{
                            %>
                                <span class="badge bg-secondary badge-status">
                                    <%= status %>
                                </span>
                            <%
                            }
                            %>
                        </td>

                        <td><%= formattedDate %></td>
                    </tr>

                <%
                    }

                    if(!found){
                %>

                    <tr>
                        <td colspan="8" class="text-center text-muted">
                            No Orders Found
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

        </div>

    </div>

</div>

<footer>
    <p>© 2026 Automated Garments E-Commerce</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>