<%-- 
    Document   : remove-cart
    Created on : Jun 10, 2026, 11:32:44 PM
    Author     : DELL
--%>

<%@ page import="java.sql.*" %>

<%
String customer = (String) session.getAttribute("customer");

if(customer == null){
    response.sendRedirect("customer-login.jsp");
    return;
}

int id = Integer.parseInt(request.getParameter("id"));

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    PreparedStatement ps = con.prepareStatement(
        "DELETE FROM cart WHERE id=? AND username=?"
    );

    ps.setInt(1, id);
    ps.setString(2, customer);

    ps.executeUpdate();

    con.close();

    response.sendRedirect("cart.jsp");

}catch(Exception e){
    out.println(e);
}
%>