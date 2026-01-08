package com.hagil.eeservlet;

import java.io.*;
import java.sql.*;
import java.util.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet(name = "ViewFriendListServlet", urlPatterns = {"/ViewFriendListServlet"})
public class ViewFriendListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieve the current user's username from the session (assuming it's stored in the session)
        String username = (String) request.getSession().getAttribute("username");

        // Fetch and display the user's friend list from the database
        List<String> friendList = getFriendList(username);

        // Set friend list as a request attribute
        request.setAttribute("friendList", friendList);

        // Forward the request to friendlist.jsp
        RequestDispatcher dispatcher = request.getRequestDispatcher("friendlist.jsp");
        dispatcher.forward(request, response);
    }


    // Method to fetch user's friend list from the database
    private List<String> getFriendList(String username) {
        List<String> friendList = new ArrayList<>();

        // Database connection parameters
        String url = "jdbc:mysql://localhost:3306/schedule";
        String usernameDB = "root";
        String passwordDB = "123456";

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            // Load the MySQL JDBC driver
            Class.forName("com.mysql.jdbc.Driver");
            // Establish connection to the database
            conn = DriverManager.getConnection(url, usernameDB, passwordDB);
            // Prepare the SQL query to fetch friend list
            String sql = "SELECT CASE WHEN user1_id = ? THEN user2_id ELSE user1_id END AS friend_id FROM friendship WHERE user1_id = ? OR user2_id = ?;";
            // Create PreparedStatement
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, username);
            pstmt.setString(3, username);

            // Execute the query
            rs = pstmt.executeQuery();
            // Process the result set
            while (rs.next()) {
                String friendUsername = rs.getString("friend_id");
                System.out.println(friendUsername);
                friendList.add(friendUsername);
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        } finally {
            // Close the resources
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        return friendList;
    }
}

