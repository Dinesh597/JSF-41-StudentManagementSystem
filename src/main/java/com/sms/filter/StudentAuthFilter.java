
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

@WebFilter(urlPatterns = {
        "/studentDashboard",
        "/student-dashboard.jsp",
        "/studentProfile",
        "/student-profile.jsp",
        "/changePassword",
        "/change-password.jsp"
})
public class StudentAuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Filter initialization
    }

    @Override
    public void doFilter(ServletRequest request,
                         ServletResponse response,
                         FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        // Prevent browser caching of protected pages
        res.setHeader("Cache-Control",
                "no-cache, no-store, must-revalidate");
        res.setHeader("Pragma", "no-cache");
        res.setDateHeader("Expires", 0);

        // Get existing student session
        HttpSession session = req.getSession(false);

        // Check student login status
        boolean loggedIn = session != null
                && session.getAttribute("studentId") != null;

        if (loggedIn) {

            // Allow authenticated student
            chain.doFilter(request, response);

        } else {

            // Redirect unauthenticated student
            res.sendRedirect(
                    req.getContextPath() + "/student-login.jsp");
        }
    }

    @Override
    public void destroy() {
        // Filter cleanup
    }
}
