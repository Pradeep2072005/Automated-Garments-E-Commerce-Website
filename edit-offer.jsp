<%-- 
    Document   : edit-offer
    Created on : Jun 11, 2026, 9:01:34 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>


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
        "DELETE FROM offers WHERE id=?"
    );

    ps.setInt(1, id);
    ps.executeUpdate();

    con.close();

    response.sendRedirect("admin-dashboard.jsp#offers");
    return;
}

/* UPDATE */
if("update".equals(action)){

    int id = Integer.parseInt(request.getParameter("id"));

    PreparedStatement ps = con.prepareStatement(
        "UPDATE offers SET offer_title=?, discount=?, category=?, valid_till=?, description=? WHERE id=?"
    );

    ps.setString(1, request.getParameter("offer_title"));
    ps.setString(2, request.getParameter("discount"));
    ps.setString(3, request.getParameter("category"));
    ps.setString(4, request.getParameter("valid_till"));
    ps.setString(5, request.getParameter("description"));
    ps.setInt(6, id);

    ps.executeUpdate();

    con.close();

    response.sendRedirect("admin-dashboard.jsp#offers");
    return;
}

/* DISPLAY */
int id = Integer.parseInt(request.getParameter("id"));

PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM offers WHERE id=?"
);

ps.setInt(1, id);

ResultSet rs = ps.executeQuery();

String title = "";
String discount = "";
String category = "";
String valid = "";
String description = "";

if(rs.next()){
    title = rs.getString("offer_title");
    discount = rs.getString("discount");
    category = rs.getString("category");
    valid = rs.getString("valid_till");
    description = rs.getString("description");
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Offer</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body{
            background:#f4f7fb;
        }

        .edit-box{
            background:white;
            padding:30px;
            margin-top:50px;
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

        <div class="col-md-7">

            <div class="edit-box">

                <h2 class="mb-4">Edit Offer</h2>

                <form method="post" action="edit-offer.jsp">

                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="id" value="<%= id %>">

                    <div class="mb-3">
                        <label>Offer Title</label>
                        <input type="text"
                               name="offer_title"
                               value="<%= title %>"
                               class="form-control"
                               required>
                    </div>

                    <div class="mb-3">
                        <label>Discount</label>
                        <input type="text"
                               name="discount"
                               value="<%= discount %>"
                               class="form-control"
                               required>
                    </div>

                    <div class="mb-3">
                        <label>Category</label>
                        <select name="category" class="form-control" required>
                            <option value="Men" <%= category.equals("Men") ? "selected" : "" %>>Men</option>
                            <option value="Women" <%= category.equals("Women") ? "selected" : "" %>>Women</option>
                            <option value="Kids" <%= category.equals("Kids") ? "selected" : "" %>>Kids</option>
                            <option value="All Categories" <%= category.equals("All Categories") ? "selected" : "" %>>All Categories</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label>Valid Till</label>
                        <input type="date"
                               name="valid_till"
                               value="<%= valid %>"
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

                    <button type="submit" class="btn btn-orange">
                        Update Offer
                    </button>

                    <a href="edit-offer.jsp?action=delete&id=<%= id %>"
                       class="btn btn-danger"
                       onclick="return confirm('Delete this offer?')">
                        Delete Offer
                    </a>

                    <a href="admin-dashboard.jsp#offers"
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