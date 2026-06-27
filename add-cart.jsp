<%-- 
    Document   : add-cart
    Created on : Jun 11, 2026, 11:31:27 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
String customer = (String) session.getAttribute("customer");

if(customer == null){
%>
<script>
    alert("Please login first");
    window.location.href="customer-login.jsp";
</script>
<%
    return;
}

String product_name = request.getParameter("product_name");
String priceStr = request.getParameter("price");
String image = request.getParameter("image");

int quantity = 1;
double price = Double.parseDouble(priceStr);
double total = price * quantity;

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    PreparedStatement ps = con.prepareStatement(
        "INSERT INTO cart(username, product_name, price, quantity, total, image) VALUES(?,?,?,?,?,?)"
    );

    ps.setString(1, customer);
    ps.setString(2, product_name);
    ps.setDouble(3, price);
    ps.setInt(4, quantity);
    ps.setDouble(5, total);
    ps.setString(6, image);

    ps.executeUpdate();

    con.close();

%>
<script>
    alert("Product Added To Cart");
    window.location.href="products.jsp";
</script>
<%

}catch(Exception e){
    out.println(e);
}
%>