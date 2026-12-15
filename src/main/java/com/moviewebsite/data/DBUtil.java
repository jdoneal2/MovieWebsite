package com.moviewebsite.data;

import java.sql.*;

// Provides utility methods for closing database resources.
public class DBUtil {

    // Closes a prepared statement if it exists.
    public static void closePreparedStatement(PreparedStatement ps) {
        try {
            if (ps != null) {
                ps.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // Closes a result set if it exists.
    public static void closeResultSet(ResultSet rs) {
        try {
            if (rs != null) {
                rs.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}