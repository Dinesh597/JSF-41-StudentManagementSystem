package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.AdminDAO;
import com.model.Admin;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private AdminDAO adminDAO;

	@Override
	public void init() throws ServletException {
		adminDAO = new AdminDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session != null && session.getAttribute("adminId") != null) {

			response.sendRedirect(request.getContextPath() + "/dashboard.jsp");

		} else {
			request.getRequestDispatcher("/login.jsp").forward(request, response);
		}
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		String username = request.getParameter("username");
		String password = request.getParameter("password");

		if (username == null || password == null || username.trim().isEmpty() || password.isEmpty()) {

			request.setAttribute("errorMessage", "Please enter username and password.");

			request.getRequestDispatcher("/login.jsp").forward(request, response);

			return;
		}

		Admin admin = adminDAO.login(username.trim(), password);

		if (admin != null) {

			HttpSession oldSession = request.getSession(false);

			if (oldSession != null) {
				oldSession.invalidate();
			}

			HttpSession session = request.getSession(true);

			session.setAttribute("adminId", admin.getId());
			session.setAttribute("adminUsername", admin.getUsername());

			session.setMaxInactiveInterval(20 * 60);

			response.sendRedirect(request.getContextPath() + "/dashboard.jsp");

		} else {

			request.setAttribute("errorMessage", "Invalid username or password.");

			request.getRequestDispatcher("/login.jsp").forward(request, response);
		}
	}
}
