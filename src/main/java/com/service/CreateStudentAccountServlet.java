
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.StudentLoginDAO;

@WebServlet("/createStudentAccount")
public class CreateStudentAccountServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private StudentLoginDAO studentLoginDAO = new StudentLoginDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        // Check admin session
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("adminId") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Read form values
        String studentIdText = request.getParameter("studentId");
        String password = request.getParameter("initialPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        // Validate empty fields
        if (studentIdText == null || studentIdText.trim().isEmpty()
                || password == null || password.isEmpty()
                || confirmPassword == null || confirmPassword.isEmpty()) {

            response.sendRedirect(
                request.getContextPath()
                + "/create-student-account.jsp?error=required"
            );
            return;
        }

        // Validate student ID
        int studentId;

        try {
            studentId = Integer.parseInt(studentIdText.trim());

            if (studentId <= 0) {
                throw new NumberFormatException();
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(
                request.getContextPath()
                + "/create-student-account.jsp?error=invalidId"
            );
            return;
        }

        // Validate password length
        if (password.length() < 8) {
            response.sendRedirect(
                request.getContextPath()
                + "/create-student-account.jsp?error=weak"
            );
            return;
        }

        // Check password confirmation
        if (!password.equals(confirmPassword)) {
            response.sendRedirect(
                request.getContextPath()
                + "/create-student-account.jsp?error=mismatch"
            );
            return;
        }

        // Check whether account already exists
        if (studentLoginDAO.accountExists(studentId)) {
            response.sendRedirect(
                request.getContextPath()
                + "/create-student-account.jsp?error=exists"
            );
            return;
        }

        // Create student login account
        boolean created =
            studentLoginDAO.createStudentAccount(studentId, password);

        if (created) {
            response.sendRedirect(
                request.getContextPath()
                + "/create-student-account.jsp?message=success"
            );
        } else {
            response.sendRedirect(
                request.getContextPath()
                + "/create-student-account.jsp?error=notfound"
            );
        }
    }
}
