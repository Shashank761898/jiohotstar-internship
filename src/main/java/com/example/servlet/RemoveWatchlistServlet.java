package com.example.servlet;

import com.example.dao.WatchlistDAO;
import com.example.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/removeWatchlist")
public class RemoveWatchlistServlet extends HttpServlet {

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
        System.out.println("Remove clicked!");
        System.out.println("User ID = " + user.getId() + ", Movie ID = " + movieId);

        watchlistDAO.remove(user.getId(), movieId);

        response.sendRedirect("watchlist");
    }
}