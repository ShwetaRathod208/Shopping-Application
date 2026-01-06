<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Customer SignIn</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f0f0f0; display: flex; justify-content: center; align-items: center; height: 100vh;">

<div style="background-color: white; padding: 30px; border-radius: 10px; box-shadow: 0px 0px 10px rgba(0,0,0,0.1); width: 350px;">
    <h2 style="text-align: center; color: #333;">Customer Sign In</h2>

    <% String message = (String) request.getAttribute("errormessage");
       if (message != null) { %>
       <p style="color:red; text-align:center;"><%= message %></p>
    <% } %>

    <form action="signin" >
        <label>Email:</label><br>
        <input type="text" name="customer-email" style="width:100%; padding:8px;"><br><br>

        <label>Password:</label><br>
        <input type="password" name="customer-password" style="width:100%; padding:8px;"><br><br>

        <input type="submit" value="Sign In" style="width:100%; padding:10px; background-color:#007bff; color:white; border:none; border-radius:5px; cursor:pointer;">
    </form>

    <div style="margin-top: 15px; text-align: center;">
        <a href="checkEmail.jsp" style="margin-right: 10px;">Forgot Password?</a>
        <a href="signup.jsp">New User</a>
    </div>
</div>

</body>
</html>
