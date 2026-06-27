<%@ page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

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
        "SELECT * FROM wholesaler_register WHERE email=? AND password=?"
    );

    ps.setString(1, email);
    ps.setString(2, password);

    ResultSet rs = ps.executeQuery();

    if(rs.next()){

        String status = rs.getString("status");

        if(status == null || status.trim().equals("")){
            status = "Pending";
        }

        if(status.equalsIgnoreCase("Approved")){

            session.setAttribute("wholesaler", email);
            session.setAttribute("wholesaler_email", email);
            session.setAttribute("wholesaler_name", rs.getString("owner_name"));

            response.sendRedirect("Available-Products.jsp");
            return;

        }else if(status.equalsIgnoreCase("Blocked")){
%>

<script>
    alert("Your account has been blocked by Admin");
    window.location.href = "wholesaler-login.jsp";
</script>

<%
        }else if(status.equalsIgnoreCase("Rejected")){
%>

<script>
    alert("Your account has been rejected by Admin");
    window.location.href = "wholesaler-login.jsp";
</script>

<%
        }else{
%>

<script>
    alert("Your account is waiting for Admin Approval");
    window.location.href = "wholesaler-login.jsp";
</script>

<%
        }

    }else{
%>

<script>
    alert("Invalid Email or Password");
    window.location.href = "wholesaler-login.jsp";
</script>

<%
    }

    rs.close();
    ps.close();
    con.close();

}catch(Exception e){
    out.println(e);
}
%>