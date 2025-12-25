
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Product</title>
</head>
<body>

<h2>Add Product</h2>

<form action="saveProduct">

    Product Name:
    <input type="text" name="productName" required />
    <br><br>

    Category:
    <input type="text" name="category" required />
    <br><br>

    Price:
    <input type="number" step="0.01" name="price" required />
    <br><br>

    Quantity:
    <input type="number" name="quantity" required />
    <br><br>

    Description:
    <textarea name="description"></textarea>
    <br><br>

    <input type="submit" value="Save Product" />

</form>

</body>
</html>
