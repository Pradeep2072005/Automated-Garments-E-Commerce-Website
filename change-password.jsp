<%-- 
    Document   : change-password
    Created on : Jun 12, 2026, 3:34:57 PM
    Author     : DELL
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String customer = (String) session.getAttribute("customer");

if(customer == null){
    response.sendRedirect("customer-login.jsp");
    return;
}

String msg = "";

if("POST".equalsIgnoreCase(request.getMethod())){

    String oldPassword = request.getParameter("old_password");
    String newPassword = request.getParameter("new_password");
    String confirmPassword = request.getParameter("confirm_password");

    try{

        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/garments",
            "root",
            ""
        );

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM customer_register WHERE username=? AND password=?"
        );

        ps.setString(1, customer);
        ps.setString(2, oldPassword);

        ResultSet rs = ps.executeQuery();

        if(rs.next()){

            if(newPassword.equals(confirmPassword)){

                PreparedStatement ps2 = con.prepareStatement(
                    "UPDATE customer_register SET password=? WHERE username=?"
                );

                ps2.setString(1, newPassword);
                ps2.setString(2, customer);

                ps2.executeUpdate();

                msg = "Password Updated Successfully";

            }else{

                msg = "New Password and Confirm Password do not match";

            }

        }else{

            msg = "Old Password Incorrect";

        }

        con.close();

    }catch(Exception e){

        msg = e.getMessage();

    }
}
%>

<!DOCTYPE html>
<html>
<head>

<title>Change Password</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="card shadow p-4">

        <h2 class="mb-4">Change Password</h2>

        <% if(!msg.equals("")){ %>

        <div class="alert alert-info">
            <%= msg %>
        </div>

        <% } %>

        <form method="post">

            <div class="mb-3">
                <label>Old Password</label>
                <input type="password"
                       name="old_password"
                       class="form-control"
                       required>
            </div>

            <div class="mb-3">
                <label>New Password</label>
                <input type="password"
                       name="new_password"
                       class="form-control"
                       required>
            </div>

            <div class="mb-3">
                <label>Confirm Password</label>
                <input type="password"
                       name="confirm_password"
                       class="form-control"
                       required>
            </div>

            <button type="submit"
                    class="btn btn-success">
                Update Password
            </button>

            <a href="customer-dashboard.jsp"
               class="btn btn-secondary">
                Back
            </a>

        </form>

    </div>

</div>

</body>
</html>