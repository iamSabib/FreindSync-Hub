package com.hagil.eeservlet;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "PostMessageServlet", urlPatterns = {"/PostMessageServlet"})
public class PostMessageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieve sender and receiver IDs from request parameters
        int senderId = Integer.parseInt(request.getParameter("senderId"));
        int receiverId = Integer.parseInt(request.getParameter("receiverId"));
        String receiverName = request.getParameter("receivername");
        // Retrieve message from the form
        String messageText = request.getParameter("message");

        // Post the message to the database
        postMessage(senderId, receiverId, messageText);

        // Set the newly posted message as a request attribute
//        Message newMessage = new Message(senderId, receiverId, messageText, new Timestamp(System.currentTimeMillis()));
//        request.setAttribute("newMessage", newMessage);
        request.setAttribute("receiverName",receiverName);
        // Redirect back to SendMessageServlet to load the updated messages
        //response.sendRedirect("SendMessageServlet?receiverName=" + receiverName);
        response.sendRedirect("SendMessageServlet?receiverUsername=" + receiverName);

    }

    private void postMessage(int senderId, int receiverId, String messageText) {
        // Database connection parameters
        String url = "jdbc:mysql://localhost:3306/schedule";
        String usernameDB = "root";
        String passwordDB = "123456";

        try (Connection conn = DriverManager.getConnection(url, usernameDB, passwordDB)) {
            // Prepare the SQL query to insert a new message
            String sql = "INSERT INTO message (sender_id, receiver_id, message) VALUES (?, ?, ?)";
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setInt(1, senderId);
                pstmt.setInt(2, receiverId);
                pstmt.setString(3, messageText);
                pstmt.executeUpdate();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}

