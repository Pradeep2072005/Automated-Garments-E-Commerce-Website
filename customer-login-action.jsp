<%@ page import="java.sql.*" %>

<%
String email = request.getParameter("email");
String password = request.getParameter("password");

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM customers WHERE email=? AND password=?"
    );

    ps.setString(1, email);
    ps.setString(2, password);

    ResultSet rs = ps.executeQuery();

    if(rs.next()){

        session.setAttribute("customer", email);
        session.setAttribute("customer_id", rs.getInt("id"));
        session.setAttribute("customer_name", rs.getString("full_name"));

        response.sendRedirect("products.jsp");

    }else{
%>
<script>
    alert("Invalid Email or Password");
    window.location.href="customer-login.jsp";
</script>
<%
    }

    con.close();

}catch(Exception e){
    out.println(e);
}
%>