<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>

<%  if(session.getAttribute("user")==null)
	 response.sendRedirect("login.jsp"); 
	 %>
	 
	 
   <h1>Soon we will be post</h1>
   <form action="postjob" method="post">
    Title: <input type="text" name="title"> <br> <br>
    Description: <textarea type="text" name="description"></textarea>  <br> <br>
    Location: <input type="text" name="location"> <br> <br>
    Salary: <input type="number" name="salary"> <br> <br>
       <input type="submit" value="POSTJOB">  <br>

    
   
   </form>
</body>
</html>