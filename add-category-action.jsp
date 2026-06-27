<%-- 
    Document   : add-category-action
    Created on : Jun 11, 2026, 4:19:02 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
String category_name = request.getParameter("category_name");

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/garments",
            "root",
            ""
    );

    PreparedStatement ps = con.prepareStatement(
        "INSERT INTO categories(category_name) VALUES(?)"
    );

    ps.setString(1, category_name);

    ps.executeUpdate();

    response.sendRedirect("admin-dashboard.jsp#categories");

}catch(Exception e){

    out.println(e);

}
%>