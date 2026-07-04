package com.example.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.example.dao.MovieDAO;
import com.example.model.Movie;

@WebServlet("/movie")
public class MovieDetailServlet extends HttpServlet {

    private MovieDAO movieDAO = new MovieDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        Long id = Long.parseLong(request.getParameter("id"));

        Movie movie = movieDAO.findById(id);

        request.setAttribute("movie", movie);

        request.getRequestDispatcher("/movie.jsp")
               .forward(request, response);
    }
}