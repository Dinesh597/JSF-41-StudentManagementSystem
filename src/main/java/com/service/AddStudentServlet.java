package com.service;




import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.StudentDAO;
import com.model.Student;

@WebServlet("/addStudent")
public class AddStudentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private StudentDAO studentDAO;

    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
            request.getContextPath() + "/add-student.jsp"
        );
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String gender = request.getParameter("gender");
        String course = request.getParameter("course");
        String address = request.getParameter("address");

        if (name == null || name.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || course == null || course.trim().isEmpty()) {

            request.setAttribute("errorMessage",
                    "Name, email and course are required.");

            request.getRequestDispatcher("/add-student.jsp")
                   .forward(request, response);
            return;
        }

        Student student = new Student(
            name.trim(),
            email.trim(),
            phone == null ? "" : phone.trim(),
            gender == null ? "" : gender.trim(),
            course.trim(),
            address == null ? "" : address.trim()
        );

        boolean result = studentDAO.addStudent(student);

        if (result) {
            response.sendRedirect(
                request.getContextPath()
                + "/add-student.jsp?success=1"
            );
        } else {
            request.setAttribute("errorMessage",
                    "Could not add student. Check whether the email already exists.");

            request.getRequestDispatcher("/add-student.jsp")
                   .forward(request, response);
        }
    }
}
