package com.moviewebsite.data;

import com.moviewebsite.model.Movie;
import java.sql.*;
import java.util.ArrayList;

// Handles retrieving movie data from the database.
public class MovieDAO {

    // Retrieves all movies from the database.
    public static ArrayList<Movie> getAllMovies() throws SQLException {

        ArrayList<Movie> movies = new ArrayList<>();

        // Gets a database connection from the connection pool.
        ConnectionPool pool = ConnectionPool.getInstance();
        Connection connection = pool.getConnection();

        PreparedStatement ps = null;
        ResultSet rs = null;

        String query = "SELECT * FROM movies";

        try {
            ps = connection.prepareStatement(query);
            rs = ps.executeQuery();

            // Creates a Movie object for each record in the database.
            while (rs.next()) {
                Movie movie = new Movie(
                        rs.getInt("id"),
                        rs.getString("title"),
                        rs.getInt("release_year"),
                        rs.getString("genre"),
                        rs.getString("description"),
                        rs.getString("director")
                );

                movies.add(movie);
            }

            return movies;
                
        // Closes database resources and returns the connection to the pool.
        } finally {
            DBUtil.closeResultSet(rs);
            DBUtil.closePreparedStatement(ps);
            pool.freeConnection(connection);
        }
    }
}