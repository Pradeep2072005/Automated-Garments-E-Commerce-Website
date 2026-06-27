<%@page import="java.sql.*"%>
<%@page import="java.io.*"%>
<%@page import="javax.servlet.http.Part"%>

<%
String product_name = request.getParameter("product_name");
String category = request.getParameter("category");
String description = request.getParameter("description");

double price =
Double.parseDouble(request.getParameter("price"));

int stock =
Integer.parseInt(request.getParameter("stock"));

int min_quantity =
Integer.parseInt(request.getParameter("min_quantity"));

String imagePath = "";

try{

    Part filePart = request.getPart("product_image");

    String fileName =
        new File(filePart.getSubmittedFileName()).getName();

    String uploadPath =
        application.getRealPath("") +
        File.separator +
        "img";

    File uploadDir = new File(uploadPath);

    if(!uploadDir.exists()){
        uploadDir.mkdirs();
    }

    filePart.write(uploadPath + File.separator + fileName);

    imagePath = "img/" + fileName;

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con =
        DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/garments",
            "root",
            ""
        );

    PreparedStatement ps =
        con.prepareStatement(
            "INSERT INTO bulk_products(product_name,category,description,image,price,stock,min_quantity) VALUES(?,?,?,?,?,?,?)"
        );

    ps.setString(1, product_name);
    ps.setString(2, category);
    ps.setString(3, description);
    ps.setString(4, imagePath);
    ps.setDouble(5, price);
    ps.setInt(6, stock);
    ps.setInt(7, min_quantity);

    ps.executeUpdate();

    con.close();
%>

<script>
alert("Bulk Product Added Successfully");
window.location.href="admin-bulk-products.jsp";
</script>

<%

}catch(Exception e){
    out.println("<h3>Error:</h3>");
    out.println(e);
}
%>