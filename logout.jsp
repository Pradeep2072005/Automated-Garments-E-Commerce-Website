<%-- 
    Document   : logout.jsp
    Created on : Jun 15, 2026, 4:46:06 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    session.invalidate();

    response.sendRedirect("products.jsp");
%>
