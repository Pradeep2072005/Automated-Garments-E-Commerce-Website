<%-- 
    Document   : customer-register-action
    Created on : Jun 10, 2026, 10:44:57 PM
    Author     : DELL
--%>

<%@page import="java.sql.*"%>

<%
    String full_name = request.getParameter("full_name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String city = request.getParameter("city");
    String address = request.getParameter("address");
    String password = request.getParameter("password");
    String cpassword = request.getParameter("cpassword");
    String userOtp = request.getParameter("otp");

    String sessionOtp = (String) session.getAttribute("register_otp");

    if (!password.equals(cpassword)) {
        out.println("<script>alert('Password not matched'); window.location='customer-register.jsp';</script>");
        return;
    }

    if (sessionOtp == null) {
        out.println("<script>alert('Please send OTP first'); window.location='customer-register.jsp';</script>");
        return;
    }

    if (!userOtp.equals(sessionOtp)) {
        out.println("<script>alert('Invalid OTP'); window.location='customer-register.jsp';</script>");
        return;
    }

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/garments",
                "root",
                ""
        );

        PreparedStatement check = con.prepareStatement(
                "SELECT * FROM customers WHERE email=?"
        );
        check.setString(1, email);

        ResultSet rs = check.executeQuery();

        if (rs.next()) {
            out.println("<script>alert('Email already registered'); window.location='customer-register.jsp';</script>");
            return;
        }

        PreparedStatement ps = con.prepareStatement(
                "INSERT INTO customers(full_name,email,phone,city,address,password) VALUES(?,?,?,?,?,?)"
        );

        ps.setString(1, full_name);
        ps.setString(2, email);
        ps.setString(3, phone);
        ps.setString(4, city);
        ps.setString(5, address);
        ps.setString(6, password);

        int i = ps.executeUpdate();

        if (i > 0) {
            session.removeAttribute("register_otp");
            out.println("<script>alert('Registration Successful'); window.location='customer-login.jsp';</script>");
        } else {
            out.println("<script>alert('Registration Failed'); window.location='customer-register.jsp';</script>");
        }

        con.close();

    } catch (Exception e) {
        out.println(e);
    }
%>