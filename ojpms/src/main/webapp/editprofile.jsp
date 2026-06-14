<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
       <%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
   <form action="edituserprofile" method="post">
   Id:<input type="number" name="id" value="${user.id}" readonly="readonly" > <br>
   Name:<input type="text" name="name" value="${user.name}"><br>
   Email:<input type="email" name="email" value="${user.email}"><br>
   Password:<input type="password" name="password" value="${user.password}"><br>
   
   <input type="submit" value="Ebit profile">
   
   </form>
</body>
</html>