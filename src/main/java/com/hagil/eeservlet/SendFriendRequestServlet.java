package com.hagil.eeservlet;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet(name = "SendFriendRequestServlet", urlPatterns = {"/SendFriendRequestServlet"})
public class SendFriendRequestServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String friendUsername = request.getParameter("friendUsername");
        String senderUsername = (String) request.getSession().getAttribute("username");

        if (senderUsername.equals(friendUsername)) {
            // If sender and receiver usernames are the same, don't process the request
            System.out.println("Same Name");
            request.setAttribute("message", "Can't send Request to Yourself");
        } else {
            sendFriendRequest(senderUsername, friendUsername, request);
        }

        // Redirect back to the home page after processing the request
        request.getRequestDispatcher("home.jsp").forward(request, response);
    }

    private void sendFriendRequest(String senderUsername, String receiverUsername, HttpServletRequest request) {
        String url = "jdbc:mysql://localhost:3306/schedule";
        String usernameDB = "root";
        String passwordDB = "123456";

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(url, usernameDB, passwordDB);

            // Check if the receiver exists in the users table
            String userCheckSql = "SELECT * FROM user WHERE username = ?";
            pstmt = conn.prepareStatement(userCheckSql);
            pstmt.setString(1, receiverUsername);
            rs = pstmt.executeQuery();

            if (!rs.next()) {
                // Receiver does not exist in the users table, return error message
                request.setAttribute("message", "Friend does not exist ");
                return;
            }

            // Check if there is already a friend request from sender to receiver
            String checkSql = "SELECT * FROM friendship WHERE (user1_id = ? AND user2_id = ?) OR (user2_id = ? AND user1_id = ?)";
            pstmt = conn.prepareStatement(checkSql);
            pstmt.setString(1, senderUsername);
            pstmt.setString(2, receiverUsername);
            pstmt.setString(3, receiverUsername);
            pstmt.setString(4, senderUsername);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                // Friend request already exists, do not send another request
                request.setAttribute("message", "You are already friends of " + receiverUsername);
            } else {
                // Send the friend request
                String insertSql = "INSERT INTO friendrequests (sender_username, receiver_username) VALUES (?, ?)";
                pstmt = conn.prepareStatement(insertSql);
                pstmt.setString(1, senderUsername);
                pstmt.setString(2, receiverUsername);
                pstmt.executeUpdate();
                request.setAttribute("message", "Friend request sent to " + receiverUsername);
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            request.setAttribute("message", "Error: Failed to send friend request");
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

}
