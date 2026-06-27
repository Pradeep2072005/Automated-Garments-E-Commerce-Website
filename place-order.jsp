<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
String customer = (String) session.getAttribute("customer");

if(customer == null){
    response.sendRedirect("customer-login.jsp");
    return;
}

String fullName = request.getParameter("full_name");
String phone = request.getParameter("phone");
String address = request.getParameter("address");
String city = request.getParameter("city");
String pincode = request.getParameter("pincode");
String paymentMethod = request.getParameter("payment_method");

String buyNow = request.getParameter("buy_now");

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    String fullAddress = address + ", " + city + " - " + pincode;

    if(buyNow != null && buyNow.equals("yes")){

        String productName = request.getParameter("product_name");
        double price = Double.parseDouble(request.getParameter("price"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        double total = price * quantity;

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO orders(customer_id, full_name, phone, product_name, quantity, total_amount, payment_method, address, order_status) VALUES(?,?,?,?,?,?,?,?,?)"
        );

        ps.setString(1, customer);
        ps.setString(2, fullName);
        ps.setString(3, phone);
        ps.setString(4, productName);
        ps.setInt(5, quantity);
        ps.setDouble(6, total);
        ps.setString(7, paymentMethod);
        ps.setString(8, fullAddress);
        ps.setString(9, "Pending");

        ps.executeUpdate();

    }else{

        String[] selectedItems = request.getParameterValues("selected_item");

        if(selectedItems == null || selectedItems.length == 0){
            response.sendRedirect("cart.jsp");
            return;
        }

        for(int i=0; i<selectedItems.length; i++){

            PreparedStatement cartPs = con.prepareStatement(
                "SELECT * FROM cart WHERE id=? AND username=?"
            );

            cartPs.setInt(1, Integer.parseInt(selectedItems[i]));
            cartPs.setString(2, customer);

            ResultSet rs = cartPs.executeQuery();

            if(rs.next()){

                String productName = rs.getString("product_name");
                int quantity = rs.getInt("quantity");
                double total = rs.getDouble("total");

                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO orders(customer_id, full_name, phone, product_name, quantity, total_amount, payment_method, address, order_status) VALUES(?,?,?,?,?,?,?,?,?)"
                );

                ps.setString(1, customer);
                ps.setString(2, fullName);
                ps.setString(3, phone);
                ps.setString(4, productName);
                ps.setInt(5, quantity);
                ps.setDouble(6, total);
                ps.setString(7, paymentMethod);
                ps.setString(8, fullAddress);
                ps.setString(9, "Pending");

                ps.executeUpdate();

                PreparedStatement del = con.prepareStatement(
                    "DELETE FROM cart WHERE id=? AND username=?"
                );

                del.setInt(1, Integer.parseInt(selectedItems[i]));
                del.setString(2, customer);
                del.executeUpdate();
            }
        }
    }

    con.close();

    out.println("<script>");
    out.println("alert('Order Placed Successfully');");
    out.println("window.location='products.jsp';");
    out.println("</script>");

}catch(Exception e){
    out.println(e);
}
%>