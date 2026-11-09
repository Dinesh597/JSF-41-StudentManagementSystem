
package com.service;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.StudentDAO;
import com.model.Student;

public class ViewStudentsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private StudentDAO studentDAO;

    private static final int PAGE_SIZE = 10;

    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int currentPage = 1;

            String pageParameter = request.getParameter("page");

            if (pageParameter != null) {
                try {
                    currentPage = Integer.parseInt(pageParameter);
                } catch (NumberFormatException e) {
                    currentPage = 1;
                }
            }

            if (currentPage < 1) {
                currentPage = 1;
            }

            String keyword = request.getParameter("keyword");

            if (keyword != null) {
                keyword = keyword.trim();

                if (keyword.isEmpty()) {
                    keyword = null;
                }
            }

            int totalStudents;

            if (keyword != null) {
                totalStudents =
                    studentDAO.getSearchResultCount(keyword);
            } else {
                totalStudents =
                    studentDAO.getTotalStudentCount();
            }

            int totalPages =
                (int) Math.ceil((double) totalStudents / PAGE_SIZE);

            if (totalPages == 0) {
                currentPage = 1;
            } else if (currentPage > totalPages) {
                currentPage = totalPages;
            }

            int offset = (currentPage - 1) * PAGE_SIZE;

            List<Student> students;

            if (keyword != null) {

                students = studentDAO.searchStudentsByPage(
                    keyword, offset, PAGE_SIZE
                );

                request.setAttribute("searchKeyword", keyword);

            } else {

                students = studentDAO.getStudentsByPage(
                    offset, PAGE_SIZE
                );
            }

            request.setAttribute("studentList", students);
            request.setAttribute("currentPage", currentPage);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("totalStudents", totalStudents);

            request.getRequestDispatcher("/view-students.jsp")
                   .forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                "errorMessage",
                "Unable to load student records."
            );

            request.setAttribute(
                "studentList",
                new java.util.ArrayList<Student>()
            );

            request.getRequestDispatcher("/view-students.jsp")
                   .forward(request, response);
        }
    }
}
