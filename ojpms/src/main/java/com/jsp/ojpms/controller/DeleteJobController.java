package com.jsp.ojpms.controller;



import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jsp.ojpms.dao.JobDao;

@WebServlet("/delete-job")
public class DeleteJobController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (req.getSession().getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int jobId = Integer.parseInt(req.getParameter("jobId"));
        JobDao.deleteJob(jobId);

        resp.sendRedirect("recruiter-home");
    }
}
