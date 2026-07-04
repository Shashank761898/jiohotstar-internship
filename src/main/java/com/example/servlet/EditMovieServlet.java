package com.example.servlet;

import com.example.dao.MovieDAO;
import com.example.model.Movie;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.text.SimpleDateFormat;

@WebServlet("/editMovie")
public class EditMovieServlet extends HttpServlet {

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

        Movie movie = movieDAO.findById(id);

        request.setAttribute("movie", movie);

        request.getRequestDispatcher("/editMovie.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Long id = Long.parseLong(request.getParameter("id"));

            Movie movie = movieDAO.findById(id);

            movie.setTitle(request.getParameter("title"));
            movie.setDescription(request.getParameter("description"));
            movie.setReleaseDate(
                    new SimpleDateFormat("yyyy-MM-dd")
                            .parse(request.getParameter("releaseDate")));
            movie.setPosterPath(request.getParameter("posterPath"));
            movie.setVideoPath(request.getParameter("videoPath"));
            movie.setViewCount(Long.parseLong(request.getParameter("viewCount")));

            movieDAO.update(movie);

            response.sendRedirect(request.getContextPath() + "/movies");

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}