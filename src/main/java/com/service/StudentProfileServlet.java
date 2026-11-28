
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.StudentDAO;
import com.model.Student;

@WebServlet("/studentProfile")
public class StudentProfileServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private StudentDAO studentDAO;

	@Override
	public void init() throws ServletException {
		studentDAO = new StudentDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("studentId") == null) {

			response.sendRedirect(request.getContextPath() + "/student-login.jsp");
			return;
		}

		int studentId = (Integer) session.getAttribute("studentId");

		Student student = studentDAO.getStudentById(studentId);

		if (student == null) {
			response.sendError(HttpServletResponse.SC_NOT_FOUND, "Student profile not found.");
			return;
		}

		request.setAttribute("student", student);

		request.getRequestDispatcher("/student-profile.jsp").forward(request, response);
	}
}
