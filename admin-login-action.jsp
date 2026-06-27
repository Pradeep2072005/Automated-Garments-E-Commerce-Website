<%-- 
    Document   : admin-login-action
    Created on : Jun 10, 2026, 9:08:37 PM
    Author     : DELL
--%>

<%@ page import="java.sql.*" %>

<%
String username = request.getParameter("username");
String password = request.getParameter("password");

try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/garments",
        "root",
        ""
    );

    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM admin_login WHERE username=? AND password=?"
    );

    ps.setString(1, username);
    ps.setString(2, password);

    ResultSet rs = ps.executeQuery();

    if(rs.next()){
    session.setAttribute("admin", username);
    response.sendRedirect("admin-dashboard.jsp");
}else{
%>
<script>
    alert("Invalid Username or Password");
    window.location.href="Admin.jsp";
</script>
<%
}
    con.close();

} catch (Exception e) {
%>
    <h2 style="color:red;">Login Error</h2>
    <p><%= e.getMessage() %></p>
<%
}
%>