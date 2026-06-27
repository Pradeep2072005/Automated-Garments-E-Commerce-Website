<%-- 
    Document   : edit-product
    Created on : Jun 11, 2026, 10:07:06 PM
    Author     : DELL
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/garments",
    "root",
    ""
);

String action = request.getParameter("action");

/* DELETE PRODUCT */
if("delete".equals(action)){

    int id = Integer.parseInt(request.getParameter("id"));

    PreparedStatement ps = con.prepareStatement(
        "DELETE FROM products WHERE id=?"
    );

    ps.setInt(1, id);
    ps.executeUpdate();

    con.close();

    response.sendRedirect("Admin-Product-Management.jsp#products");
    return;
}

/* UPDATE PRODUCT */
if("update".equals(action)){

    int id = Integer.parseInt(request.getParameter("id"));

    PreparedStatement ps = con.prepareStatement(
        "UPDATE products SET product_name=?, category=?, price=?, stock=?, image=?, description=? WHERE id=?"
    );

    ps.setString(1, request.getParameter("product_name"));
    ps.setString(2, request.getParameter("category"));
    ps.setDouble(3, Double.parseDouble(request.getParameter("price")));
    ps.setInt(4, Integer.parseInt(request.getParameter("stock")));
    ps.setString(5, request.getParameter("image"));
    ps.setString(6, request.getParameter("description"));
    ps.setInt(7, id);

    ps.executeUpdate();

    con.close();

    response.sendRedirect("Admin-Product-Management.jsp#products");
    return;
}

/* LOAD PRODUCT */
int id = Integer.parseInt(request.getParameter("id"));

PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM products WHERE id=?"
);

ps.setInt(1, id);

ResultSet rs = ps.executeQuery();

String product_name = "";
String category = "";
String image = "";
String description = "";
double price = 0;
int stock = 0;

if(rs.next()){
    product_name = rs.getString("product_name");
    category = rs.getString("category");
    image = rs.getString("image");
    description = rs.getString("description");
    price = rs.getDouble("price");
    stock = rs.getInt("stock");
}

con.close();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Product</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body{
            background:#f4f7fb;
        }

        .edit-box{
            background:white;
            padding:30px;
            margin-top:40px;
            border-radius:20px;
            box-shadow:0 5px 20px rgba(0,0,0,0.10);
        }

        .btn-orange{
            background:#ff6b35;
            color:white;
            border:none;
        }

        .btn-orange:hover{
            background:#e85d2a;
            color:white;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="row justify-content-center">

        <div class="col-md-8">

            <div class="edit-box">

                <h2 class="mb-4">Edit Product</h2>

                <form action="edit-product.jsp" method="post">

                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="id" value="<%= id %>">

                    <div class="mb-3">
                        <label>Product Name</label>
                        <input type="text"
                               name="product_name"
                               value="<%= product_name %>"
                               class="form-control"
                               required>
                    </div>

                    <div class="mb-3">
                        <label>Category</label>

                        <select name="category" class="form-control" required>
                            <option value="Men" <%= category.equals("Men") ? "selected" : "" %>>Men</option>
                            <option value="Women" <%= category.equals("Women") ? "selected" : "" %>>Women</option>
                            <option value="Kids" <%= category.equals("Kids") ? "selected" : "" %>>Kids</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label>Price</label>
                        <input type="number"
                               name="price"
                               value="<%= price %>"
                               class="form-control"
                               required>
                    </div>

                    <div class="mb-3">
                        <label>Stock</label>
                        <input type="number"
                               name="stock"
                               value="<%= stock %>"
                               class="form-control"
                               required>
                    </div>

                    <div class="mb-3">
                        <label>Image Path</label>
                        <input type="text"
                               name="image"
                               value="<%= image %>"
                               class="form-control"
                               required>
                    </div>

                    <div class="mb-3">
                        <label>Description</label>
                        <textarea name="description"
                                  class="form-control"
                                  rows="4"
                                  required><%= description %></textarea>
                    </div>

                    <button type="submit" class="btn btn-success">
                        Update Product
                    </button>

                    <a href="edit-product.jsp?action=delete&id=<%= id %>"
                       class="btn btn-danger"
                       onclick="return confirm('Are you sure want to delete this product?')">
                        Delete Product
                    </a>

                    <a href="Admin-Product-Management.jsp#products"
                       class="btn btn-secondary">
                        Back
                    </a>

                </form>

            </div>

        </div>

    </div>

</div>

</body>
</html>