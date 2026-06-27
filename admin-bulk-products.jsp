<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String admin = (String) session.getAttribute("admin");

if(admin == null){
    response.sendRedirect("Admin.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Bulk Products Management</title>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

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

        .section-box{
            background:white;
            padding:30px;
            border-radius:20px;
            box-shadow:0 5px 20px rgba(0,0,0,0.10);
        }

        .section-title{
            color:#ff6b35;
            font-weight:bold;
            margin-bottom:25px;
        }

        .btn-orange{
            background:#ff6b35;
            color:white;
            border:none;
            border-radius:10px;
        }

        .btn-orange:hover{
            background:#e85d2a;
            color:white;
        }

        .bulk-img{
            width:70px;
            height:70px;
            object-fit:cover;
            border-radius:10px;
        }

        .table-dark th{
            background:#111827 !important;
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
    <a href="admin-bulk-products.jsp" class="active"><i class="bi bi-box-seam-fill"></i>Bulk Products</a>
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

    <div class="section-box">

        <h3 class="section-title">
            <i class="bi bi-box-seam-fill"></i>
            Bulk Products Management
        </h3>

       <form action="BulkProductServlet"
      method="post"
      enctype="multipart/form-data">

            <div class="row">

                <div class="col-md-6 mb-3">
                    <label>Product Name</label>
                    <input type="text"
                           name="product_name"
                           class="form-control"
                           required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Category</label>
                    <select name="category" class="form-control" required>
                        <option value="">Select Category</option>
                        <option value="Men">Men</option>
                        <option value="Women">Women</option>
                        <option value="Kids">Kids</option>
                    </select>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Price</label>
                    <input type="number"
                           step="0.01"
                           name="price"
                           class="form-control"
                           required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Stock</label>
                    <input type="number"
                           name="stock"
                           class="form-control"
                           required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Minimum Quantity</label>
                    <input type="number"
                           name="min_quantity"
                           class="form-control"
                           required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Upload Product Image</label>
                    <input type="file"
       name="product_image"
       class="form-control"
       accept="image/*"
       required>
                </div>

                <div class="col-md-12 mb-3">
                    <label>Description</label>
                    <textarea name="description"
                              class="form-control"
                              rows="4"
                              required></textarea>
                </div>

            </div>

            <button type="submit" class="btn btn-orange">
                <i class="bi bi-plus-circle-fill"></i>
                Add Bulk Product
            </button>

        </form>

        <hr>

        <h4 class="section-title mt-4">
            <i class="bi bi-list-ul"></i>
            Bulk Products List
        </h4>

        <table class="table table-hover">

            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Image</th>
                    <th>Name</th>
                    <th>Category</th>
                    <th>Price</th>
                    <th>Stock</th>
                    <th>Min Qty</th>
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
                ResultSet rs = st.executeQuery("SELECT * FROM bulk_products ORDER BY id DESC");

                boolean found = false;

                while(rs.next()){
                    found = true;
            %>

                <tr>
                    <td><%= rs.getInt("id") %></td>

                    <td>
                        <img src="<%= rs.getString("image") %>" class="bulk-img">
                    </td>

                    <td><%= rs.getString("product_name") %></td>
                    <td><%= rs.getString("category") %></td>
                    <td>₹<%= rs.getDouble("price") %></td>
                    <td><%= rs.getInt("stock") %></td>
                    <td><%= rs.getInt("min_quantity") %></td>
                </tr>

            <%
                }

                if(!found){
            %>

                <tr>
                    <td colspan="7" class="text-center text-muted">
                        No bulk products added.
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

    </div>

</div>

</body>
</html>