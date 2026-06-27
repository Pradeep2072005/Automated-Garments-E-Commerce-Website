<%-- 
    Document   : bulk-order-action
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String wholesaler = (String) session.getAttribute("wholesaler");

if(wholesaler == null){
    response.sendRedirect("wholesaler-login.jsp");
    return;
}

String product_name = request.getParameter("product_name");
String quantityStr = request.getParameter("quantity");
String address = request.getParameter("address");
String payment_method = request.getParameter("payment_method");

int quantity = 0;
double price = 0;
double total_amount = 0;

try{
    quantity = Integer.parseInt(quantityStr);

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    PreparedStatement ps1 = con.prepareStatement(
        "SELECT price FROM products WHERE product_name=?"
    );

    ps1.setString(1, product_name);

    ResultSet rs = ps1.executeQuery();

    if(rs.next()){
        price = rs.getDouble("price");
    }

    total_amount = price * quantity;

    PreparedStatement ps2 = con.prepareStatement(
        "INSERT INTO bulk_orders(wholesaler_username, product_name, quantity, total_amount, address, payment_method, order_status) VALUES(?,?,?,?,?,?,?)"
    );

    ps2.setString(1, wholesaler);
    ps2.setString(2, product_name);
    ps2.setInt(3, quantity);
    ps2.setDouble(4, total_amount);
    ps2.setString(5, address);
    ps2.setString(6, payment_method);
    ps2.setString(7, "Pending");

    ps2.executeUpdate();

    con.close();

%>

<script>
    alert("Bulk Order Placed Successfully");
    window.location.href = "Available-Products.jsp#orders";
</script>

<%

}catch(Exception e){
    out.println("<script>");
    out.println("alert('Bulk Order Failed: " + e.getMessage().replace("'", "") + "');");
    out.println("window.location.href='Available-Products.jsp';");
    out.println("</script>");
}
%>