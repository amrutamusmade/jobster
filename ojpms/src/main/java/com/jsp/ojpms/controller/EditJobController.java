package com.jsp.ojpms.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.jsp.ojpms.dao.JobDao;
import com.jsp.ojpms.entity.Job;

@WebServlet("/edit-job")
public class EditJobController extends HttpServlet {

    // GET: Show edit form pre-filled with current job data
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        if (session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int jobId = Integer.parseInt(req.getParameter("jobId"));
        Job job = JobDao.getJobById(jobId);

        req.setAttribute("job", job);
        req.getRequestDispatcher("edit-job.jsp").forward(req, resp);
    }

    // POST: Save updated job
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int jobId = Integer.parseInt(req.getParameter("jobId"));
        String title = req.getParameter("title");
        String description = req.getParameter("description");
        String location = req.getParameter("location");
        double salary = Double.parseDouble(req.getParameter("salary"));

        JobDao.updateJob(jobId, title, description, location, salary);

        resp.sendRedirect("recruiter-home");
    }
}
