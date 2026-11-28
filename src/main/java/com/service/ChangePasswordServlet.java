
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

import Util.PasswordUtil;

@WebServlet("/changePassword")
public class ChangePasswordServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private StudentLoginDAO studentLoginDAO = new StudentLoginDAO();

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("studentId") == null) {

			response.sendRedirect(request.getContextPath() + "/student-login.jsp");
			return;
		}

		int studentId = (Integer) session.getAttribute("studentId");

		String currentPassword = request.getParameter("currentPassword");

		String newPassword = request.getParameter("newPassword");

		String confirmPassword = request.getParameter("confirmPassword");

		String redirect = request.getContextPath() + "/change-password.jsp?error=";

		if (currentPassword == null || newPassword == null || confirmPassword == null
				|| currentPassword.trim().isEmpty() || newPassword.isEmpty() || confirmPassword.isEmpty()) {

			response.sendRedirect(redirect + "required");
			return;
		}

		if (newPassword.length() < 8) {
			response.sendRedirect(redirect + "weak");
			return;
		}

		if (!newPassword.equals(confirmPassword)) {
			response.sendRedirect(redirect + "mismatch");
			return;
		}

		if (currentPassword.equals(newPassword)) {
			response.sendRedirect(redirect + "weak");
			return;
		}

		StudentAccount account = studentLoginDAO.getStudentById(studentId);

		if (account == null || !PasswordUtil.verifyPassword(currentPassword, account.getPasswordHash())) {

			response.sendRedirect(redirect + "invalidCurrent");
			return;
		}

		boolean updated = studentLoginDAO.updateStudentPassword(studentId, newPassword);

		if (updated) {
			response.sendRedirect(request.getContextPath() + "/change-password.jsp?message=success");
		} else {
			response.sendRedirect(redirect + "failed");
		}
	}
}
