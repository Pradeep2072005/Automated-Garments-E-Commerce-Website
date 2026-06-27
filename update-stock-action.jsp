<%-- 
    Document   : update-stock-action
    Created on : Jun 11, 2026, 4:30:12 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
int id = Integer.parseInt(request.getParameter("id"));
int stock = Integer.parseInt(request.getParameter("stock"));

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    PreparedStatement ps = con.prepareStatement(
        "UPDATE products SET stock=? WHERE id=?"
    );

    ps.setInt(1, stock);
    ps.setInt(2, id);

    ps.executeUpdate();

    con.close();

    response.sendRedirect("Admin-Stock-Management.jsp#stock");

}catch(Exception e){
    out.println(e);
}
%>
