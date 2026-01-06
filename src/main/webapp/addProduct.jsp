<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Add Product</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f9f9f9; padding: 50px;">

<h2 style="text-align: center;">Add Product</h2>

<form action="addProduct"  style="width: 300px; margin: auto; padding: 20px; border: 1px solid #ccc; background-color: #fff; border-radius: 8px;">
    
    <label>Enter Product Name:</label><br>
    <input type="text" name="pname" style="width: 100%; padding: 5px;"><br><br>

    <label>Enter Product Price:</label><br>
    <input type="text" name="pprice" style="width: 100%; padding: 5px;"><br><br>

    <label>Enter Product Brand:</label><br>
    <input type="text" name="pbrand" style="width: 100%; padding: 5px;"><br><br>

    <input type="submit" value="Submit" style="width: 100%; padding: 8px; background-color: #4CAF50; color: white; border: none; cursor: pointer; border-radius: 4px;">
</form>

</body>
</html>
