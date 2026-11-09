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

@WebServlet("/updateStudent")
public class UpdateStudentServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private StudentDAO studentDAO;

	@Override
	public void init() throws ServletException {
		studentDAO = new StudentDAO();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("adminId") == null) {
			response.sendRedirect(request.getContextPath() + "/login");
			return;
		}

		try {
			int id = Integer.parseInt(request.getParameter("id"));

			String name = request.getParameter("name");
			String email = request.getParameter("email");
			String phone = request.getParameter("phone");
			String gender = request.getParameter("gender");
			String course = request.getParameter("course");
			String address = request.getParameter("address");

			if (name == null || name.trim().isEmpty() || email == null || email.trim().isEmpty() || course == null
					|| course.trim().isEmpty()) {

				session.setAttribute("errorMessage", "Name, email and course are required.");

				response.sendRedirect(request.getContextPath() + "/editStudent?id=" + id);
				return;
			}

			Student student = new Student(id, name.trim(), email.trim(), phone == null ? "" : phone.trim(), gender,
					course.trim(), address == null ? "" : address.trim());

			boolean updated = studentDAO.updateStudent(student);

			if (updated) {
				session.setAttribute("successMessage", "Student details updated successfully!");
			} else {
				session.setAttribute("errorMessage", "Unable to update student details.");
			}

			response.sendRedirect(request.getContextPath() + "/students");

		} catch (NumberFormatException e) {

			response.sendRedirect(request.getContextPath() + "/students");

		} catch (Exception e) {

			e.printStackTrace();

			session.setAttribute("errorMessage", "An error occurred while updating student details.");

			response.sendRedirect(request.getContextPath() + "/students");
		}
	}
}
