<%-- 
    Document   : add-offer-action
    Created on : Jun 11, 2026, 4:34:00 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
String offer_title = request.getParameter("offer_title");
String discount = request.getParameter("discount");
String category = request.getParameter("category");
String valid_till = request.getParameter("valid_till");
String description = request.getParameter("description");

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    PreparedStatement ps = con.prepareStatement(
        "INSERT INTO offers(offer_title,discount,category,valid_till,description) VALUES(?,?,?,?,?)"
    );

    ps.setString(1, offer_title);
    ps.setString(2, discount);
    ps.setString(3, category);
    ps.setString(4, valid_till);
    ps.setString(5, description);

    ps.executeUpdate();

    con.close();

    response.sendRedirect("admin-dashboard.jsp#offers");

}catch(Exception e){
    out.println(e);
}
%>