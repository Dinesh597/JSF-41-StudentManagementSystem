
package com.sms.filter;

import java.io.IOException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebFilter(urlPatterns = { "/dashboard", "/dashboard.jsp", "/addStudent", "/students", "/view-students.jsp",
		"/editStudent", "/edit-student.jsp", "/updateStudent", "/deleteStudent", "/searchStudent", "/add-student.jsp",
		"/createStudentAccount" })
public class AuthFilter implements Filter {

	@Override
	public void init(FilterConfig filterConfig) throws ServletException {
		// Initialize admin authentication filter
	}

	@Override
	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
			throws IOException, ServletException {

		HttpServletRequest req = (HttpServletRequest) request;
		HttpServletResponse res = (HttpServletResponse) response;

		// Prevent browser caching of protected admin pages
		res.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
		res.setHeader("Pragma", "no-cache");
		res.setDateHeader("Expires", 0);

		// Get existing session without creating a new one
		HttpSession session = req.getSession(false);

		// Check admin login status
		boolean adminLoggedIn = session != null && session.getAttribute("adminId") != null;

		if (adminLoggedIn) {

			// Allow authenticated admin
			chain.doFilter(request, response);

		} else {

			// Redirect unauthenticated user to admin login
			res.sendRedirect(req.getContextPath() + "/login");
		}
	}

	@Override
	public void destroy() {
		// Clean up filter resources
	}
}
