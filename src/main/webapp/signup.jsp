<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Customer Signup</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f0f8ff; display: flex; justify-content: center; align-items: center; height: 100vh;">

<div style="background-color: #ffffff; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1); width: 350px;">
    <h2 style="text-align: center; color: #333;">Customer Sign Up</h2>
    
    <form action="signup" >
        <label>Name:</label><br>
        <input type="text" name="customerName" style="width:100%; padding: 8px;"><br><br>

        <label>Email:</label><br>
        <input type="text" name="customerEmail" style="width:100%; padding: 8px;"><br><br>

        <label>Password:</label><br>
        <input type="text" name="customerPassword" style="width:100%; padding: 8px;"><br><br>

        <label>Phone Number:</label><br>
        <input type="text" name="customerPhoneNumber" style="width:100%; padding: 8px;"><br><br>

        <label>Pincode:</label><br>
        <input type="text" name="customerPincode" style="width:100%; padding: 8px;"><br><br>

        <input type="submit" value="Register" style="width:100%; padding: 10px; background-color: #28a745; color: white; border: none; border-radius: 5px; cursor: pointer;">
    </form>
</div>

</body>
</html>
