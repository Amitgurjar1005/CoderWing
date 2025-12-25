
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Form</title>
</head>
<body>

<h2>User Registration Form</h2>

<form action="userEntry">

     Name:
    <input type="text" name="name" required />
    <br><br>

    Surname:
    <input type="text" name="surname" />
    <br><br>

    Age:
    <input type="number" name="age" required />
    <br><br>

    Work:
    <input type="text" name="work" />
    <br><br>

    Email:
    <input type="email" name="email" required />
    <br><br>

    <input type="submit" value="Submit" />

</form>

</body>
</html>
