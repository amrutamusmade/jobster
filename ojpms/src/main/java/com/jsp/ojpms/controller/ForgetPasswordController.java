package com.jsp.ojpms.controller;
import com.jsp.ojpms.util.PasswordUtil;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jsp.ojpms.dao.UserDao;

@WebServlet (value="/reset")
public class ForgetPasswordController extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub

		
		String email =req.getParameter("email");
		 String password =req.getParameter("password");
		 String encodedPassword = PasswordUtil.encode(password);
		 if(UserDao.updatePassword(email, encodedPassword)) {
			    req.setAttribute("msg", "PasswordReset Successfully");
			    req.getRequestDispatcher("login.jsp").forward(req, resp);
			} else {
			    req.setAttribute("msg1", "Email Not Register");
			    req.getRequestDispatcher("reset.jsp").forward(req, resp);
			   
			}
	}

}
