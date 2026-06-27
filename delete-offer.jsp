<%-- 
    Document   : delete-offer
    Created on : Jun 11, 2026, 8:59:28 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
int id = Integer.parseInt(request.getParameter("id"));

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    PreparedStatement ps = con.prepareStatement(
        "DELETE FROM offers WHERE id=?"
    );

    ps.setInt(1, id);
    ps.executeUpdate();

    con.close();

    response.sendRedirect("admin-dashboard.jsp#offers");

}catch(Exception e){
    out.println(e);
}
%>