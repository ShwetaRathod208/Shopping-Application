<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Confirm Password</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f8f9fa; display: flex; justify-content: center; align-items: center; height: 100vh;">

<div style="background-color: #fff; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1); width: 350px;">
    <h2 style="text-align: center;">Confirm Password</h2>

    <form action="updatePassword">
        <label>Enter New Password:</label><br>
        <input type="password" name="customer-password" style="width: 100%; padding: 8px;"><br><br>

        <label>Confirm New Password:</label><br>
        <input type="password" name="confirm-password" style="width: 100%; padding: 8px;"><br><br>

        <input type="submit" value="Update" style="width: 100%; padding: 10px; background-color: #28a745; color: white; border: none; border-radius: 5px; cursor: pointer;">
    </form>
</div>

</body>
</html>
