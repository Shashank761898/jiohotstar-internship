package com.example.servlet;

import com.example.dao.WatchlistDAO;
import com.example.model.Movie;
import com.example.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/watchlist")
public class WatchlistServlet extends HttpServlet {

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

        List<Movie> movies = watchlistDAO.listByUser(user.getId());

        request.setAttribute("movies", movies);

        request.getRequestDispatcher("/watchlist.jsp")
               .forward(request, response);
    }
}