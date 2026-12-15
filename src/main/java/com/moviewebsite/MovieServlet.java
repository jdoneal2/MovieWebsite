package com.moviewebsite;

import com.moviewebsite.data.MovieDAO;
import com.moviewebsite.model.Movie;
import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.Locale;
import java.util.Random;

// Handles movie browsing, searching, and managing favorites.
@WebServlet(name = "MovieServlet", urlPatterns = {"/movies"})
public class MovieServlet extends HttpServlet {

    // Handles requests to browse and search for movies.
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String search = request.getParameter("search");

        // Validates the search input.
        if (search != null && search.isBlank()) {
            request.setAttribute("errorMessage", "Please enter a movie title.");
        }

        ArrayList<Movie> movies;

        try {
            movies = MovieDAO.getAllMovies();
        } catch (SQLException e) {
            throw new ServletException("Unable to retrieve movies from database", e);
        }

        // Filters movies by the search term, ignoring capitalization.
        if (search != null && !search.isBlank()) {
            String searchTerm = search.trim().toLowerCase(Locale.ROOT);

            movies.removeIf(currentMovie
                    -> !currentMovie.getTitle().toLowerCase(Locale.ROOT).contains(searchTerm));
        }

        Movie movie = null;

        String movieId = request.getParameter("id");

        // Selects a random movie when the homepage is visited.
        if (search == null && movieId == null && !movies.isEmpty()) {
            Random random = new Random();
            movie = movies.get(random.nextInt(movies.size()));
        }

        // Finds the movie selected by the user.
        if (movieId != null) {
            for (Movie currentMovie : movies) {
                if (String.valueOf(currentMovie.getId()).equals(movieId)) {
                    movie = currentMovie;
                    break;
                }
            }
        }

        HttpSession session = request.getSession();

        // Creates a favorites list if one does not already exist.
        if (session.getAttribute("favorites") == null) {
            ArrayList<Movie> favorites = new ArrayList<>();
            session.setAttribute("favorites", favorites);
        }

        // Passes movie data to the JSP for display.
        request.setAttribute("movie", movie);
        request.setAttribute("movies", movies);

        request.getRequestDispatcher("/movies.jsp").forward(request, response);
    }

    // Handles adding and removing movies from favorites.
    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        ArrayList<Movie> favorites
                = (ArrayList<Movie>) session.getAttribute("favorites");

        if (favorites == null) {
            favorites = new ArrayList<>();
            session.setAttribute("favorites", favorites);
        }

        String action = request.getParameter("action");
        String movieId = request.getParameter("id");

        ArrayList<Movie> movies;

        try {
            movies = MovieDAO.getAllMovies();
        } catch (SQLException e) {
            throw new ServletException("Unable to retrieve movies from database", e);
        }

        Movie selectedMovie = null;

        // Finds the movie being added or removed.
        for (Movie currentMovie : movies) {
            if (String.valueOf(currentMovie.getId()).equals(movieId)) {
                selectedMovie = currentMovie;
                break;
            }
        }

        if (selectedMovie != null) {

            if ("add".equals(action)) {

                boolean alreadyAdded = false;

                // Checks for duplicate movies in the favorites list.
                for (Movie favorite : favorites) {
                    if (favorite.getId() == selectedMovie.getId()) {
                        alreadyAdded = true;
                        break;
                    }
                }

                if (!alreadyAdded) {
                    favorites.add(selectedMovie);
                }

            // Removes the selected movie from favorites.
            } else if ("remove".equals(action)) {
                int selectedId = selectedMovie.getId();
                favorites.removeIf(favorite -> favorite.getId() == selectedId);
            }

            // Preserves the currently displayed movie when possible.
            String currentId = request.getParameter("currentId");

            String redirectId = currentId != null
                    ? currentId : String.valueOf(selectedMovie.getId());

            response.sendRedirect(request.getContextPath()
                    + "/movies?id=" + redirectId);

        } else {
            response.sendRedirect(request.getContextPath() + "/movies");
        }
    }

    @Override
    public String getServletInfo() {
        return "Movie website servlet with session management";
    }
}