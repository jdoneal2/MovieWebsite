package com.moviewebsite.data;

import java.sql.Connection;
import java.sql.SQLException;
import javax.sql.DataSource;
import javax.naming.InitialContext;
import javax.naming.NamingException;

// Manages database connections using a connection pool.
public class ConnectionPool {

    private static ConnectionPool pool = null;
    private static DataSource dataSource = null;

    // Locates the database connection pool configured in Tomcat.
    private ConnectionPool() {
        try {
            InitialContext ic = new InitialContext();
            dataSource = (DataSource) ic.lookup(
                    "java:comp/env/jdbc/movie_db");
        } catch (NamingException e) {
            throw new IllegalStateException(
                    "Unable to find the database connection pool", e);
        }
    }

    // Ensures that only one instance of the connection pool is created.
    public static synchronized ConnectionPool getInstance() {
        if (pool == null) {
            pool = new ConnectionPool();
        }
        return pool;
    }

    // Retrieves a connection from the pool.
    public Connection getConnection() throws SQLException {
        return dataSource.getConnection();
    }

    // Returns a connection to the pool when it is no longer needed.
    public void freeConnection(Connection connection) {
        try {
            if (connection != null) {
                connection.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}