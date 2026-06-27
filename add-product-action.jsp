<%-- 
    Document   : product-action
    Created on : Jun 11, 2026, 3:43:21 PM
    Author     : DELL
--%>

<%@page import="java.sql.*"%>

<%
String product_name = request.getParameter("product_name");
String category = request.getParameter("category");
String price = request.getParameter("price");
String stock = request.getParameter("stock");
String image = request.getParameter("image");
String description = request.getParameter("description");

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/garments",
            "root",
            ""
    );

    PreparedStatement ps = con.prepareStatement(
        "INSERT INTO products(product_name,category,price,stock,image,description) VALUES(?,?,?,?,?,?)"
    );

    ps.setString(1, product_name);
    ps.setString(2, category);
    ps.setDouble(3, Double.parseDouble(price));
    ps.setInt(4, Integer.parseInt(stock));
    ps.setString(5, image);
    ps.setString(6, description);

    int i = ps.executeUpdate();

    if(i > 0){

        response.sendRedirect("admin-dashboard.jsp");

    }else{

        out.println("Product Not Added");

    }

}catch(Exception e){

    out.println(e);

}
%>
