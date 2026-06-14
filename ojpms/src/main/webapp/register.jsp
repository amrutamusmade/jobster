<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
  <h1>Welcome to Register Page</h1>
  <form action="register" method="post">
  Name: <input type="text" name="name"> <br>
  Email: <input type="email" name="email"> <br>
  Password: <input type="password" name="password"> <br>
  Role<select name="role">
   <option value="JOB_SEEKER" > JobSeeker</option>
   <option value="RECRUITER" > Recruiter</option>
  </select> <br>
  <input type="submit" value="Register">
  
  
  </form>
</body>
</html>