
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.StudentLoginDAO;
import com.model.StudentAccount;

@WebServlet("/studentLogin")
public class StudentLoginServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private StudentLoginDAO loginDAO;

	@Override
	public void init() throws ServletException {
		loginDAO = new StudentLoginDAO();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		// Validate input
		if (email == null || password == null || email.trim().isEmpty() || password.isEmpty()) {

			response.sendRedirect(request.getContextPath() + "/student-login.jsp?error=required");

			return;
		}

		// Authenticate student
		StudentAccount student = loginDAO.authenticateStudent(email.trim(), password);

		if (student != null) {

			// Create a new session
			HttpSession oldSession = request.getSession(false);

			if (oldSession != null) {
				oldSession.invalidate();
			}

			HttpSession session = request.getSession(true);

			session.setAttribute("studentId", student.getStudentId());

			session.setAttribute("studentName", student.getName());

			session.setAttribute("studentEmail", student.getEmail());

			session.setMaxInactiveInterval(20 * 60);

			// Redirect to student dashboard
			response.sendRedirect(request.getContextPath() + "/studentDashboard");

		} else {

			// Invalid login
			response.sendRedirect(request.getContextPath() + "/student-login.jsp?error=invalid");
		}
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		response.sendRedirect(request.getContextPath() + "/student-login.jsp");
	}
}
