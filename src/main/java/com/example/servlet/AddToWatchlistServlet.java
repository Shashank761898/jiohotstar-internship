package com.example.servlet;

import com.example.dao.WatchlistDAO;
import com.example.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/addToWatchlist")
public class AddToWatchlistServlet extends HttpServlet {

    private WatchlistDAO watchlistDAO = new WatchlistDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }

        User user = (User) session.getAttribute("user");

        Long movieId = Long.parseLong(request.getParameter("id"));

        watchlistDAO.add(user.getId(), movieId);

        response.sendRedirect("movies");
    }
}