<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Login Page</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f2f2f2; display: flex; justify-content: center; align-items: center; height: 100vh;">

<div style="background-color: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1); width: 350px; text-align: center;">

    <h2 style="color: #333;">Login</h2>

    <%
    String message = (String) request.getAttribute("errormessage");
    if (message != null) {
    %>
        <p style="color: red;"><%= message %></p>
    <% 
    }

    String m2 = (String) request.getAttribute("updatedPassword");
    if (m2 != null) {
    %>
        <p style="color: green;"><%= m2 %></p>
    <% } %>

    <form action="Login" style="text-align: left;">
        <label>Phone Number:</label><br>
        <input type="text" name="employee-phoneNumber" style="width: 100%; padding: 8px; margin: 5px 0;"><br>

        <label>Password:</label><br>
        <input type="text" name="employee-password" style="width: 100%; padding: 8px; margin: 5px 0;"><br><br>

        <input type="submit" value="Login" style="width: 100%; padding: 10px; background-color: #4CAF50; color: white; border: none; cursor: pointer; border-radius: 5px;">
    </form>

    <div style="margin-top: 15px;">
        <a href="takePhoneNumber.jsp" style="text-decoration: none; color: #2196F3;">Forget Password?</a><br>
        <a href="register.jsp" style="text-decoration: none; color: #2196F3;">New User</a>
    </div>

</div>

</body>
</html>
