<%@ page import="java.util.List" %>
<%@ page import="com.spa.dto.Product" %>

<%
    List<Product> products = (List<Product>) request.getAttribute("products");
%>

<html>
<head>
    <title>Home Page</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f9f9f9; padding: 30px;">

<h2 style="text-align: center;">All Products</h2>

<% if (products != null) { %>
    <table border="1" style="width: 80%; margin: auto; border-collapse: collapse; background-color: #fff;">
        <tr style="background-color: #007bff; color: white;">
            <th style="padding: 10px;">ID</th>
            <th style="padding: 10px;">Name</th>
            <th style="padding: 10px;">Price</th>
            <th style="padding: 10px;">Brand</th>
            <th style="padding: 10px;">Action</th>
        </tr>
        <% for (Product p : products) { %>
        <tr style="text-align: center;">
            <td style="padding: 10px;"><%= p.getPid() %></td>
            <td style="padding: 10px;"><%= p.getPname() %></td>
            <td style="padding: 10px;"><%= p.getPprice() %></td>
            <td style="padding: 10px;"><%= p.getPbrand() %></td>
            <td style="padding: 10px;">
                <a href="addToCart?pid=<%= p.getPid() %>" style="color: white; background-color: #28a745; padding: 6px 12px; text-decoration: none; border-radius: 5px;">Add to Cart</a>
            </td>
        </tr>
        <% } %>
    </table>
<% } else { %>
    <p style="text-align: center; color: red;">No products available.</p>
<% } %>

<% if (request.getAttribute("message") != null) { %>
    <p style="text-align: center; color: green;"><%= request.getAttribute("message") %></p>
<% } %>

</body>
</html>
