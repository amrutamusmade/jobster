package com.jsp.ojpms.controller;

import com.jsp.ojpms.util.PasswordUtil;
import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.jsp.ojpms.dao.JobDao;
import com.jsp.ojpms.dao.UserDao;
import com.jsp.ojpms.entity.Job;
import com.jsp.ojpms.entity.User;

@WebServlet(value = "/login")
public class LoginController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {


    	String email = req.getParameter("email");
        String password = req.getParameter("password");

        System.out.println("Email :" + email);
        System.out.println("Password :" + password);

        String encodedPassword = PasswordUtil.encode(password);
        User user = UserDao.getUser(email, encodedPassword);

        if (user != null) {
            HttpSession session = req.getSession(true);
            session.setAttribute("user", user);

            if (user.getRole().equals("JOB_SEEKER")) {
                resp.sendRedirect("user-dashboard.jsp");

            } else if (user.getRole().equals("RECRUITER")) {
                // Load recruiter's own jobs and forward to dashboard
                List<Job> jobs = JobDao.getJobsByRecruiter(user.getId());
                req.setAttribute("jobs", jobs);
                req.getRequestDispatcher("recruiter-dashboard.jsp").forward(req, resp);
            }

        } else {
            req.setAttribute("error", "Invalid Credential");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
        }
    }
}