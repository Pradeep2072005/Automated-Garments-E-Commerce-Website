<%-- 
    Document   : edit-category
    Created on : Jun 11, 2026, 9:07:37 PM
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

/* DELETE */
if("delete".equals(action)){

    int id = Integer.parseInt(request.getParameter("id"));

    PreparedStatement ps = con.prepareStatement(
        "DELETE FROM categories WHERE id=?"
    );

    ps.setInt(1, id);
    ps.executeUpdate();

    con.close();

    response.sendRedirect("admin-dashboard.jsp#categories");
    return;
}

/* UPDATE */
if("update".equals(action)){

    int id = Integer.parseInt(request.getParameter("id"));
    String category_name = request.getParameter("category_name");

    PreparedStatement ps = con.prepareStatement(
        "UPDATE categories SET category_name=? WHERE id=?"
    );

    ps.setString(1, category_name);
    ps.setInt(2, id);

    ps.executeUpdate();

    con.close();

    response.sendRedirect("admin-dashboard.jsp#categories");
    return;
}

/* DISPLAY */
int id = Integer.parseInt(request.getParameter("id"));

PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM categories WHERE id=?"
);

ps.setInt(1, id);

ResultSet rs = ps.executeQuery();

String category_name = "";

if(rs.next()){
    category_name = rs.getString("category_name");
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Category</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body{
            background:#f4f7fb;
        }

        .edit-box{
            background:white;
            padding:30px;
            margin-top:60px;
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

        <div class="col-md-6">

            <div class="edit-box">

                <h2 class="mb-4">Edit Category</h2>

                <form method="post" action="edit-category.jsp">

                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="id" value="<%= id %>">

                    <div class="mb-3">
                        <label>Category Name</label>
                        <input type="text"
                               name="category_name"
                               value="<%= category_name %>"
                               class="form-control"
                               required>
                    </div>

                    <button type="submit" class="btn btn-orange">
                        Update Category
                    </button>

                    <a href="edit-category.jsp?action=delete&id=<%= id %>"
                       class="btn btn-danger"
                       onclick="return confirm('Delete this category?')">
                        Delete Category
                    </a>

                    <a href="admin-dashboard.jsp#categories"
                       class="btn btn-dark">
                        Back
                    </a>

                </form>

            </div>

        </div>

    </div>

</div>

</body>
</html>