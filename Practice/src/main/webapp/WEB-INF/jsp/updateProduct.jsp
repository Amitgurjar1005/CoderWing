
<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="com.example.demo.Product"%>
<%
    Product p = (Product) request.getAttribute("p");
%>

<% if(p != null) { %>
<form action="updateProduct" method="post">
    <input type="hidden" name="productId" value="<%= p.getProductId() %>" />
    Product Name: <input type="text" name="productName" value="<%= p.getProductName() %>" required /><br><br>
    Category: <input type="text" name="category" value="<%= p.getCategory() %>" required /><br><br>
    Price: <input type="number" step="0.01" name="price" value="<%= p.getPrice() %>" required /><br><br>
    Quantity: <input type="number" name="quantity" value="<%= p.getQuantity() %>" required /><br><br>
    Description: <textarea name="description"><%= p.getDescription() %></textarea><br><br>
    <input type="submit" value="Update Product" />
</form>
<% } else { %>
<p style="color:red;">Product not found!</p>
<% } %>
