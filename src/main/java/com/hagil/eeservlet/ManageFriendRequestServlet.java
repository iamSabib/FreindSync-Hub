package com.hagil.eeservlet;
import java.io.IOException;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet(name = "ManageFriendRequestServlet", urlPatterns = {"/ManageFriendRequestServlet"})
public class ManageFriendRequestServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String url = "jdbc:mysql://localhost:3306/schedule";
    private static final String usernameDB = "root";
    private static final String passwordDB = "123456";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String senderUsername = request.getParameter("senderUsername");
        String receiverUsername = request.getParameter("receiverUsername");

        if (action.equals("accept")) {
            acceptFriendRequest(senderUsername, receiverUsername);
        } else if (action.equals("delete")) {
            rejectFriendRequest(senderUsername, receiverUsername);
        }

        // Redirect back to the friend request page
        response.sendRedirect("RequestFetcherServlet");
    }

    private void acceptFriendRequest(String senderUsername, String receiverUsername) {
        try (Connection conn = DriverManager.getConnection(url, usernameDB, passwordDB)) {
            // Insert the friendship into the database
            String insertFriendshipSql = "INSERT INTO friendship (user1_id, user2_id) VALUES (?, ?)";
            try (PreparedStatement insertStmt = conn.prepareStatement(insertFriendshipSql)) {
                insertStmt.setString(1, senderUsername);
                insertStmt.setString(2, receiverUsername);
                insertStmt.executeUpdate();
            }
            // Delete both friend requests from the friend_requests table
            deleteFriendRequest(senderUsername, receiverUsername, conn);
            deleteFriendRequest(receiverUsername, senderUsername, conn);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private void rejectFriendRequest(String senderUsername, String receiverUsername) {
        try (Connection conn = DriverManager.getConnection(url, usernameDB, passwordDB)) {
            // Delete the friend request initiated by the sender
            deleteFriendRequest(senderUsername, receiverUsername, conn);
            // Delete the friend request initiated by the receiver
            deleteFriendRequest(receiverUsername, senderUsername, conn);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private void deleteFriendRequest(String senderUsername, String receiverUsername, Connection conn) {
        try {
            // Prepare the SQL query to delete the friend request
            String sql = "DELETE FROM friendrequests WHERE sender_username = ? AND receiver_username = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setString(1, senderUsername);
                pstmt.setString(2, receiverUsername);
                pstmt.executeUpdate();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}


