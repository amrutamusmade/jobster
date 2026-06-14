package com.jsp.ojpms.controller;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jsp.ojpms.dao.UserDao;
import com.jsp.ojpms.entity.User;
import com.jsp.ojpms.util.PasswordUtil;
@WebServlet(value="/edituserprofile")
public class EditUserProfileController extends HttpServlet{
@Override
protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	  String stringID=req.getParameter("id");
	  String name=req.getParameter("name");
	  String email=req.getParameter("email");
	  String password=req.getParameter("password");
	  int id=Integer.parseInt(stringID);
	  
	  System.out.println(stringID);
	  System.out.println(name);
	  System.out.println(email);
	  System.out.println(password);
	  
	  // Encode the password safely:
	  // - if it's the unchanged pre-filled (already encoded) value, decode it first to avoid double-encoding
	  // - if it's a new plain-text password, encode it directly
	  String finalPassword;
	  try {
	      String decoded = PasswordUtil.decode(password);
	      finalPassword = PasswordUtil.encode(decoded);
	  } catch (Exception e) {
	      finalPassword = PasswordUtil.encode(password);
	  }
	  
	  User user=new User();
	  user.setId(id);
	  user.setName(name);
	  user.setEmail(email);
	  user.setPassword(finalPassword);
	 UserDao.updateProfile(user);
	  req.setAttribute("msg","Profile UpdateSuccesfully");
	  req.getRequestDispatcher("user-dashboard.jsp");
}
}
