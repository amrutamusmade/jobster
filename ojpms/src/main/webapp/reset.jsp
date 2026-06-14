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
     <form action="reset"><br>
     Email: <input type="email" name="email" placeholder="Enter Existing Email Id.."> <br> <br>
     Password: <input type="password" name="password" placeholder="Enter New Password.."> <br><br>
       <input type="submit" value="RESET PASSWORD"><br>
     </form>
     
     <p style="color: red;">${msg1}</p>
</body>
</html>