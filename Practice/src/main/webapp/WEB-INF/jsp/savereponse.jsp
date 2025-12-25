
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Product Details</title>
</head>
<body>

<h2>Product Details</h2>

Product Name: ${p.productName} <br>
Category: ${p.category} <br>
Price: ${p.price} <br>
Quantity: ${p.quantity} <br>
Description: ${p.description} <br>

<a href="updateProduct?id=${p.productId}">Update Product</a>
<br>
<a href="/viewProducts">Back to Inventory</a>

</body>
</html>
