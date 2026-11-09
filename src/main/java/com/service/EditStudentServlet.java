package com.service;



import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.StudentDAO;
import com.model.Student;

@WebServlet("/editStudent")
public class EditStudentServlet extends HttpServlet {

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
			String idValue = request.getParameter("id");

			if (idValue == null || idValue.trim().isEmpty()) {
				response.sendRedirect(request.getContextPath() + "/students");
				return;
			}

			int id = Integer.parseInt(idValue);

			Student student = studentDAO.getStudentById(id);

			if (student == null) {
				request.getSession().setAttribute("errorMessage", "Student record not found.");
				response.sendRedirect(request.getContextPath() + "/students");
				return;
			}

			request.setAttribute("student", student);

			request.getRequestDispatcher("/edit-student.jsp").forward(request, response);

		} catch (NumberFormatException e) {

			response.sendRedirect(request.getContextPath() + "/students");

		} catch (Exception e) {

			e.printStackTrace();

			request.getSession().setAttribute("errorMessage", "Unable to load student details.");

			response.sendRedirect(request.getContextPath() + "/students");
		}
	}
}
