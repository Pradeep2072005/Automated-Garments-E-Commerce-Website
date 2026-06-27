<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String wholesaler = (String) session.getAttribute("wholesaler");

if(wholesaler == null){
    response.sendRedirect("wholesaler-login.jsp");
    return;
}

String productName = request.getParameter("product_name");
double price = Double.parseDouble(request.getParameter("price"));
String image = request.getParameter("image");
int quantity = Integer.parseInt(request.getParameter("quantity"));

double total = price * quantity;

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    PreparedStatement check = con.prepareStatement(
        "SELECT * FROM wholesaler_cart WHERE wholesaler_email=? AND product_name=?"
    );

    check.setString(1, wholesaler);
    check.setString(2, productName);

    ResultSet rs = check.executeQuery();

    if(rs.next()){

        int oldQty = rs.getInt("quantity");
        int newQty = oldQty + quantity;
        double newTotal = newQty * price;

        PreparedStatement upd = con.prepareStatement(
            "UPDATE wholesaler_cart SET quantity=?, total=? WHERE wholesaler_email=? AND product_name=?"
        );

        upd.setInt(1, newQty);
        upd.setDouble(2, newTotal);
        upd.setString(3, wholesaler);
        upd.setString(4, productName);

        upd.executeUpdate();

    }else{

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO wholesaler_cart(wholesaler_email, product_name, price, image, quantity, total) VALUES(?,?,?,?,?,?)"
        );

        ps.setString(1, wholesaler);
        ps.setString(2, productName);
        ps.setDouble(3, price);
        ps.setString(4, image);
        ps.setInt(5, quantity);
        ps.setDouble(6, total);

        ps.executeUpdate();
    }

    con.close();

    out.println("<script>");
    out.println("alert('Product Added To Cart');");
    out.println("window.location='wholesaler-cart.jsp';");
    out.println("</script>");

}catch(Exception e){
    out.println(e);
}
%>