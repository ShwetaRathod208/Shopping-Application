<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Update Employee Password</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f2f2f2; padding: 50px;">

<h2 style="text-align: center;">Confirm Employee Password</h2>

<form action="updateEmpPassword" 
      style="width: 300px; margin: auto; padding: 20px; background-color: white; border: 1px solid #ccc; border-radius: 8px;">

    <label>Enter New Password:</label><br>
    <input type="password" name="employee-password" 
           style="width: 100%; padding: 8px;"><br><br>

    <label>Confirm New Password:</label><br>
    <input type="password" name="confirm-password" 
           style="width: 100%; padding: 8px;"><br><br>

    <input type="submit" value="Update" 
           style="width: 100%; padding: 10px; background-color: #4CAF50; color: white; border: none; border-radius: 4px; cursor: pointer;">
</form>

</body>
</html>
