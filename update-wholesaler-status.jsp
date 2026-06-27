<%-- 
    Document   : update-wholesaler-status
    Created on : Jun 11, 2026, 9:35:45 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
int id = Integer.parseInt(request.getParameter("id"));
String status = request.getParameter("status");

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    PreparedStatement ps = con.prepareStatement(
        "UPDATE wholesaler_register SET status=? WHERE id=?"
    );

    ps.setString(1, status);
    ps.setInt(2, id);

    ps.executeUpdate();

    con.close();

    response.sendRedirect("Admin-Wholesaler-Management.jsp#wholesalers");

}catch(Exception e){
    out.println(e);
}
%>
