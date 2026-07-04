package com.example.servlet;

import com.example.dao.MovieDAO;
import com.example.model.Movie;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/movies")
public class MovieServlet extends HttpServlet {

    private MovieDAO movieDAO = new MovieDAO();

   
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("search");

        List<Movie> movies;

        if (keyword != null && !keyword.trim().isEmpty()) {
            movies = movieDAO.search(keyword, 0, 100);
        } else {
            movies = movieDAO.listAll(0, 100);
        }

        request.setAttribute("movies", movies);
        request.getRequestDispatcher("/movies.jsp").forward(request, response);
    }
}