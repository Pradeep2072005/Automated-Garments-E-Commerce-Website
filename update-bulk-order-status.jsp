<%-- 
    Document   : update-bulk-order-status
    Created on : Jun 12, 2026, 4:16:22 PM
    Author     : DELL
--%>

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
        "UPDATE bulk_orders SET order_status=? WHERE id=?"
    );

    ps.setString(1, order_status);
    ps.setInt(2, Integer.parseInt(id));

    ps.executeUpdate();

    con.close();

    response.sendRedirect("admin-dashboard.jsp#bulkorders");

}catch(Exception e){
    out.println(e);
}
%>
