
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/studentDashboard")
public class StudentDashboardServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		// Check student login
		if (session == null || session.getAttribute("studentId") == null) {

			response.sendRedirect(request.getContextPath() + "/student-login.jsp");

			return;
		}

		// Forward to student dashboard JSP
		request.getRequestDispatcher("/student-dashboard.jsp").forward(request, response);
	}
}
