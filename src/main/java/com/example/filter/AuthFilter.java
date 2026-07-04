package com.example.filter;

import com.example.model.User;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Ensures that a user is logged in before accessing protected resources.
 */
@WebFilter("/profile/*") // can be extended to other protected URLs via "/*" pattern and internal checks
public class AuthFilter implements Filter {
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // no init needed
    }

    @Override
    public void doFilter(ServletRequest servletRequest, ServletResponse servletResponse, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) servletRequest;
        HttpServletResponse resp = (HttpServletResponse) servletResponse;
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            // Not logged in – redirect to login page
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        // User object is available for JSPs via request attribute
        User user = (User) session.getAttribute("user");
        req.setAttribute("currentUser", user);
        chain.doFilter(req, resp);
    }

    @Override
    public void destroy() {
        // no cleanup needed
    }
}
