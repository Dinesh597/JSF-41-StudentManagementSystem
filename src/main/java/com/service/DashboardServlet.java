package com.service;



import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.StudentDAO;

public class DashboardServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private StudentDAO studentDAO;

	@Override
	public void init() throws ServletException {
		studentDAO = new StudentDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		try {

			int totalStudents = studentDAO.getTotalStudents();
			int totalCourses = studentDAO.getTotalCourses();

			request.setAttribute("totalStudents", totalStudents);
			request.setAttribute("totalCourses", totalCourses);

			request.getRequestDispatcher("/dashboard.jsp").forward(request, response);

		} catch (Exception e) {

			e.printStackTrace();

			request.setAttribute("errorMessage", "Unable to load dashboard statistics.");

			request.getRequestDispatcher("/dashboard.jsp").forward(request, response);
		}
	}
}