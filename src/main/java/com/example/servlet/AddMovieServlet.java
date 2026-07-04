package com.example.servlet;

import com.example.dao.MovieDAO;
import com.example.model.Movie;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.text.SimpleDateFormat;

@WebServlet("/addMovie")
public class AddMovieServlet extends HttpServlet {

    private MovieDAO movieDAO = new MovieDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/addMovie.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Movie movie = new Movie();

            movie.setTitle(request.getParameter("title"));
            movie.setDescription(request.getParameter("description"));

            movie.setReleaseDate(
                new SimpleDateFormat("yyyy-MM-dd")
                        .parse(request.getParameter("releaseDate"))
            );

            movie.setPosterPath(request.getParameter("posterPath"));
            movie.setVideoPath(request.getParameter("videoPath"));
            movie.setViewCount(Long.parseLong(request.getParameter("viewCount")));

            movieDAO.create(movie);

            response.sendRedirect(request.getContextPath() + "/movies");

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}