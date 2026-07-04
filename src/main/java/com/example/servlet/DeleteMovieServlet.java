package com.example.servlet;

import com.example.dao.MovieDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/deleteMovie")
public class DeleteMovieServlet extends HttpServlet {

    private MovieDAO movieDAO = new MovieDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        com.example.model.User user =
                (com.example.model.User) session.getAttribute("user");

        if (user.getRole() != com.example.model.User.Role.ADMIN) {
            response.sendRedirect(request.getContextPath() + "/movies");
            return;
        }

        Long id = Long.parseLong(request.getParameter("id"));

        movieDAO.delete(id);

        response.sendRedirect(request.getContextPath() + "/movies");
    }
}