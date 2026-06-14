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
   Name: ${user.name} <br>
   Email:${user.email} <br>
   Role:${user.role} <br>
   <form action ="editprofile">
   <input type="text" hidden="" name="userId" value="${user.id}"> 
   <input type="submit"   value="Edit"> 
   
   
   </form>
</body>
</html>