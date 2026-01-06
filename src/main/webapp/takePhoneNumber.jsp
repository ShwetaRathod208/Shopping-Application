<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Check Phone Number</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f4f4f4; display: flex; justify-content: center; align-items: center; height: 100vh;">

<div style="background-color: #ffffff; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1); width: 350px;">
    <h2 style="text-align: center;">Verify Phone Number</h2>

    <% String error = (String) request.getAttribute("errorPhoneNumber");
       if (error != null) { %>
        <p style="color: red; text-align: center;"><%= error %></p>
    <% } %>

    <form action="checkPhoneNumber" method="post">
        <label>Enter Phone Number:</label><br>
        <input type="text" name="employee-phoneNumber" style="width: 100%; padding: 8px; margin-top: 5px;"><br><br>

        <input type="submit" value="Next" style="width: 100%; padding: 10px; background-color: #007bff; color: white; border: none; border-radius: 5px; cursor: pointer;">
    </form>
</div>

</body>
</html>
