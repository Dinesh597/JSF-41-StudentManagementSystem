package com.service;




import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.StudentDAO;

public class DeleteStudentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private StudentDAO studentDAO;

    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String idValue = request.getParameter("id");

            if (idValue == null || idValue.trim().isEmpty()) {
                response.sendError(400, "Student ID is required.");
                return;
            }

            int id = Integer.parseInt(idValue);

            if (id <= 0) {
                response.sendError(400, "Invalid student ID.");
                return;
            }

            boolean deleted = studentDAO.deleteStudent(id);

            if (deleted) {
                response.sendRedirect(
                    request.getContextPath() + "/students?message=deleted"
                );
            } else {
                response.sendError(404, "Student record not found.");
            }

        } catch (NumberFormatException e) {
            response.sendError(400, "Invalid student ID.");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500, "Unable to delete student.");
        }
    }
}
