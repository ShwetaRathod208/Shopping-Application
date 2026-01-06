<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Check Email</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f0f0f0; padding: 50px;">

<%
String message = (String) request.getAttribute("errorEmail");
if (message != null) {
%>
    <h2 style="color: red; text-align: center;"><%= message %></h2>
<% 
}
%>

<form action="checkEmail" style="width: 300px; margin: auto; padding: 20px; border: 1px solid #ccc; background-color: #fff; border-radius: 8px;">
    <label>Email:</label><br>
    <input type="text" name="customer-email" style="width: 100%; padding: 5px;"><br><br>
    <input type="submit" value="Next" style="width: 100%; padding: 8px; background-color: #4CAF50; color: white; border: none; border-radius: 4px; cursor: pointer;">
</form>

</body>
</html>
