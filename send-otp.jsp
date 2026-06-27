<%-- 
    Document   : send-otp
    Created on : Jun 15, 2026, 3:43:53 PM
    Author     : DELL
--%>

<%@page import="java.util.*"%>
<%@page import="javax.mail.*"%>
<%@page import="javax.mail.internet.*"%>

<%
String toEmail = request.getParameter("email");

if(toEmail == null || toEmail.trim().equals("")){
    out.println("<script>alert('Email required'); window.location='customer-register.jsp';</script>");
    return;
}

Random rand = new Random();
int otp = 100000 + rand.nextInt(900000);

session.setAttribute("register_otp", String.valueOf(otp));

final String fromEmail = "varatharajpradeep00@gmail.com";
final String appPassword = "ijtk baid pcmi rrhy";

Properties props = new Properties();
props.put("mail.smtp.host", "smtp.gmail.com");
props.put("mail.smtp.port", "587");
props.put("mail.smtp.auth", "true");
props.put("mail.smtp.starttls.enable", "true");

Session mailSession = Session.getInstance(props, new Authenticator() {
    protected PasswordAuthentication getPasswordAuthentication() {
        return new PasswordAuthentication(fromEmail, appPassword);
    }
});

try {
    Message message = new MimeMessage(mailSession);
    message.setFrom(new InternetAddress(fromEmail));
    message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
    message.setSubject("Automated Garments OTP Verification");

    message.setText(
        "Hello Customer,\n\n" +
        "Your OTP for Automated Garments registration is: " + otp + "\n\n" +
        "Do not share this OTP with anyone.\n\n" +
        "Thank you."
    );

    Transport.send(message);

    out.print("success");

} catch(Exception e) {
    out.println("<h3>Error sending OTP</h3>");
    out.println(e);
}
%>