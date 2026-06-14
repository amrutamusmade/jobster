
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Login Page</title>
</head>
<body>

<h1>Welcome to Login Page</h1>

<form action="login" method="post">

    Email:
    <input type="email" name="email" required>
    <br><br>

    Password:
    <input type="password" name="password" required>
    <br><br>

    <input type="submit" value="Login">

</form>
  <a href="reset.jsp">Forgot Password</a>
  
  <p style="color: green;">${msg}</p>
  
<p style="color:red">${error}</p>

</body>
</html>