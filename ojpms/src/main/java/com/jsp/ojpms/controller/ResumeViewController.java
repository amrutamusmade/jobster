package com.jsp.ojpms.controller;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/view-resume")
public class ResumeViewController extends HttpServlet {

    // ✅ Must match the same path as ApplyJobController
    private static final String UPLOAD_DIR = "C:/jobportal_resumes";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        if (session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String fileName = req.getParameter("file");

        // Security check
        if (fileName == null || fileName.contains("..") || fileName.contains("/") || fileName.contains("\\")) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid file name.");
            return;
        }

        File file = new File(UPLOAD_DIR + File.separator + fileName);

        System.out.println("Looking for resume at: " + file.getAbsolutePath());
        System.out.println("File exists: " + file.exists());

        if (!file.exists()) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Resume not found: " + fileName);
            return;
        }

        if (fileName.toLowerCase().endsWith(".pdf")) {
            resp.setContentType("application/pdf");
        } else if (fileName.toLowerCase().endsWith(".doc")) {
            resp.setContentType("application/msword");
        } else if (fileName.toLowerCase().endsWith(".docx")) {
            resp.setContentType("application/vnd.openxmlformats-officedocument.wordprocessingml.document");
        } else {
            resp.setContentType("application/octet-stream");
        }

        resp.setHeader("Content-Disposition", "inline; filename=\"" + fileName + "\"");
        resp.setContentLengthLong(file.length());

        try (FileInputStream fis = new FileInputStream(file);
             OutputStream out = resp.getOutputStream()) {
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = fis.read(buffer)) != -1) {
                out.write(buffer, 0, bytesRead);
            }
        }
    }
}