<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Wholesaler Management</title>
    <meta charset="UTF-8">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>
        body{ background:#f5f6fa; font-family:Arial,sans-serif; }
        .sidebar{
            width:260px; height:100vh; position:fixed; background:#111827;
            color:white; padding:20px 15px; overflow-y:auto; left:0; top:0;
        }
        .sidebar img{ width:80px; height:80px; border-radius:50%; background:white; padding:5px; }
        .sidebar h4{ color:#ff6b35; font-weight:bold; margin-top:10px; }
        .sidebar a{
            display:block; color:#d1d5db; text-decoration:none;
            padding:13px 18px; margin:8px 0; border-radius:12px; font-weight:500;
        }
        .sidebar a i{ margin-right:10px; color:#ff6b35; }
        .sidebar a:hover,.sidebar a.active{ background:#ff6b35; color:white; }
        .sidebar a:hover i,.sidebar a.active i{ color:white; }
        .main-content{ margin-left:260px; padding:30px; }
        .topbar,.section-box{
            background:white; border-radius:18px; box-shadow:0 4px 15px rgba(0,0,0,0.08);
        }
        .topbar{ padding:20px 25px; margin-bottom:25px; }
        .topbar h2{ color:#111827; font-weight:bold; }
        .section-box{ padding:25px; margin-top:30px; }
        .section-title{ color:#ff6b35; font-weight:bold; margin-bottom:20px; }
        .table-dark th{ background:#111827 !important; }
        @media(max-width:768px){
            .sidebar{ position:relative; width:100%; height:auto; }
            .main-content{ margin-left:0; padding:15px; }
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
    <a href="Admin-Product-Management.jsp"><i class="bi bi-bag-fill"></i>Products</a>
    <a href="admin-bulk-products.jsp"><i class="bi bi-box-seam-fill"></i>Bulk Products</a>
    <a href="Admin-Stock-Management.jsp"><i class="bi bi-box-seam-fill"></i>Stock</a>
    <a href="Admin-Offer-Management.jsp"><i class="bi bi-gift-fill"></i>Offers</a>
    <a href="Admin-Order-Management.jsp"><i class="bi bi-cart-check-fill"></i>Orders</a>
    <a href="Admin-Customer-Management.jsp"><i class="bi bi-people-fill"></i>Customers</a>
    <a href="Admin-Wholesaler-Management.jsp" class="active"><i class="bi bi-building-fill"></i>Wholesalers</a>
    <a href="admin-dashboard.jsp"><i class="bi bi-bar-chart-fill"></i>Reports</a>
    <a href="index.jsp" onclick="return confirm('Are you sure you want to logout?')">
        <i class="bi bi-box-arrow-right"></i>Logout
    </a>
</div>

<div class="main-content">

    <div class="topbar">
        <h2><i class="bi bi-building-fill"></i> Wholesaler Management</h2>
        <p class="mb-0">Approve, reject, block and manage wholesaler requests</p>
    </div>

    <div class="section-box">
        <h3 class="section-title">Wholesaler List</h3>

        <div class="table-responsive">
            <table class="table table-hover">

                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Company</th>
                        <th>Owner</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>GST</th>
                        <th>Business Type</th>
                        <th>Address</th>
                        <th>Proof</th>
                        <th>Status</th>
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
                        "SELECT * FROM wholesaler_register ORDER BY id ASC"
                    );

                    while(rs.next()){
                %>

                    <tr>
                        <td><%= rs.getInt("id") %></td>
                        <td><%= rs.getString("company_name") %></td>
                        <td><%= rs.getString("owner_name") %></td>
                        <td><%= rs.getString("email") %></td>
                        <td><%= rs.getString("phone") %></td>
                        <td><%= rs.getString("gst_number") %></td>
                        <td><%= rs.getString("business_type") %></td>
                        <td><%= rs.getString("address") %></td>

                        <td>
                            <%
                            String proof = rs.getString("proof_file");

                            if(proof != null && !proof.trim().equals("")){
                                String proofPath = proof;

                                if(!proofPath.startsWith("uploads/")){
                                    proofPath = "uploads/" + proofPath;
                                }
                            %>

                                <a href="<%= proofPath %>" target="_blank" class="btn btn-info btn-sm">
                                    View
                                </a>

                            <%
                            }else{
                            %>

                                <span class="text-danger">No File</span>

                            <%
                            }
                            %>
                        </td>

                        <td>
                            <%
                            String status = rs.getString("status");

                            if(status == null || status.trim().equals("")){
                                status = "Pending";
                            }

                            if(status.equalsIgnoreCase("Approved")){
                            %>
                                <span class="badge bg-success">Approved</span>
                            <%
                            }else if(status.equalsIgnoreCase("Rejected")){
                            %>
                                <span class="badge bg-danger">Rejected</span>
                            <%
                            }else if(status.equalsIgnoreCase("Blocked")){
                            %>
                                <span class="badge bg-dark">Blocked</span>
                            <%
                            }else{
                            %>
                                <span class="badge bg-warning text-dark">Pending</span>
                            <%
                            }
                            %>
                        </td>

                        <td>
                            <a href="approve-wholesaler.jsp?id=<%= rs.getInt("id") %>"
                               class="btn btn-success btn-sm mb-1"
                               onclick="return confirm('Approve this wholesaler?')">
                                Approve
                            </a>

                            <a href="reject-wholesaler.jsp?id=<%= rs.getInt("id") %>"
                               class="btn btn-danger btn-sm mb-1"
                               onclick="return confirm('Reject this wholesaler?')">
                                Reject
                            </a>

                            <a href="block-wholesaler.jsp?id=<%= rs.getInt("id") %>"
                               class="btn btn-dark btn-sm mb-1"
                               onclick="return confirm('Block this wholesaler?')">
                                Block
                            </a>
                        </td>
                    </tr>

                <%
                    }

                    rs.close();
                    st.close();
                    con.close();

                }catch(Exception e){
                    out.println("<tr><td colspan='11' class='text-danger'>" + e + "</td></tr>");
                }
                %>

                </tbody>

            </table>
        </div>
    </div>

</div>

</body>
</html>