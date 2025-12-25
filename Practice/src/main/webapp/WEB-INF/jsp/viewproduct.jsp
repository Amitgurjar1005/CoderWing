<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.example.demo.Product"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Product Inventory</title>
</head>
<body>

<h2>All Products in Inventory</h2>

<table border="1" cellpadding="5">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Category</th>
        <th>Price</th>
        <th>Quantity</th>
        <th>Description</th>
        <th>Actions</th>
    </tr>

<%
    List<Product> products = (List<Product>) request.getAttribute("products");
    if (products != null) {
        for (Product p : products) {
%>
    <tr>
        <td><%= p.getProductId() %></td>
        <td><%= p.getProductName() %></td>
        <td><%= p.getCategory() %></td>
        <td><%= p.getPrice() %></td>
        <td><%= p.getQuantity() %></td>
        <td><%= p.getDescription() %></td>
        <td>
            <a href="updateProduct?id=<%= p.getProductId() %>">Update</a> |
            <a href="deleteProduct?id=<%= p.getProductId() %>" 
               onclick="return confirm('Are you sure you want to delete this product?');">
               Delete
            </a>
        </td>
    </tr>
<%
        }
    }
%>
</table>

<br>
<a href="addProduct">Add New Product</a>

</body>
</html>
