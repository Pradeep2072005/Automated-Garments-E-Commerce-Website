<%-- 
    Document   : update-order-status
    Created on : Jun 11, 2026, 9:14:57 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
String id = request.getParameter("id");
String order_status = request.getParameter("order_status");

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    PreparedStatement ps = con.prepareStatement(
        "UPDATE orders SET order_status=? WHERE id=?"
    );

    ps.setString(1, order_status);
    ps.setInt(2, Integer.parseInt(id));

    ps.executeUpdate();

    con.close();

    response.sendRedirect("admin-dashboard.jsp#orders");

}catch(Exception e){
    out.println(e);
}
%>
