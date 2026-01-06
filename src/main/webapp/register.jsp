<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Employee Registration</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f4f4f4; display: flex; justify-content: center; align-items: center; height: 100vh;">

<div style="background-color: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1); width: 400px;">

    <h2 style="text-align: center; color: #333;">Register</h2>

    <form action="registerEmployee" >
        <label>Name:</label><br>
        <input type="text" name="employeeName" style="width: 100%; padding: 8px; margin: 5px 0;"><br>

        <label>Email:</label><br>
        <input type="text" name="employeeEmail" style="width: 100%; padding: 8px; margin: 5px 0;"><br>

        <label>Password:</label><br>
        <input type="text" name="employeePassword" style="width: 100%; padding: 8px; margin: 5px 0;"><br>

        <label>Phone:</label><br>
        <input type="text" name="employeePhoneNumber" style="width: 100%; padding: 8px; margin: 5px 0;"><br>

        <label>Pincode:</label><br>
        <input type="text" name="employeePincode" style="width: 100%; padding: 8px; margin: 5px 0;"><br>

        <label>Role:</label><br>
        <select name="employeeRole" style="width: 100%; padding: 8px; margin: 5px 0;">
          <option value="employee">Employee</option>
          <option value="manager">Manager</option>
        </select><br><br>

        <input type="submit" value="Register" style="width: 100%; padding: 10px; background-color: #4CAF50; color: white; border: none; border-radius: 5px; cursor: pointer;">
    </form>

</div>

</body>
</html>
