package com.hagil.eeservlet;

import java.io.*;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet(name = "SendMessageServlet", urlPatterns = {"/SendMessageServlet"})
public class SendMessageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String receiverUsername = request.getParameter("receiverUsername");
        System.out.println(receiverUsername);
        String senderUsername = (String) request.getSession().getAttribute("username");

        int senderId = getUserIdByUsername(senderUsername);
        int receiverId = getUserIdByUsername(receiverUsername);

        // Retrieve all messages for the sender and receiver
        List<Message> messages = getMessages(senderId, receiverId);

        request.setAttribute("senderId", senderId);
        request.setAttribute("senderName", senderUsername);
        request.setAttribute("receiverUsername", receiverUsername);
        request.setAttribute("receiverId", receiverId);
        request.setAttribute("messages", messages);

        RequestDispatcher dispatcher = request.getRequestDispatcher("messages.jsp");
        dispatcher.forward(request, response);
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String receiverUsername = request.getParameter("receiverUsername");
        String senderUsername = (String) request.getSession().getAttribute("username");

        int senderId = getUserIdByUsername(senderUsername);
        int receiverId = getUserIdByUsername(receiverUsername);

        List<Message> messages = getMessages(senderId, receiverId);

        // Add the newly posted message to the list of messages if available
//        Message newMessage = (Message) request.getAttribute("newMessage");
//        if (newMessage != null) {
//            messages.add(newMessage);
//        }

        request.setAttribute("senderId", senderId);
        request.setAttribute("senderName", senderUsername);
        request.setAttribute("receiverUsername", receiverUsername);
        request.setAttribute("receiverId", receiverId);
        request.setAttribute("messages", messages);
        RequestDispatcher dispatcher = request.getRequestDispatcher("messages.jsp");
        dispatcher.forward(request, response);
    }

    private int getUserIdByUsername(String username) {
        int userId = -1;

        // Database connection parameters
        String url = "jdbc:mysql://localhost:3306/schedule";
        String usernameDB = "root";
        String passwordDB = "123456";

        try (Connection conn = DriverManager.getConnection(url, usernameDB, passwordDB)) {
            String sql = "SELECT user_id FROM user WHERE username = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setString(1, username);
                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        userId = rs.getInt("user_id");
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return userId;
    }

    private List<Message> getMessages(int senderId, int receiverId) {
        List<Message> messages = new ArrayList<>();

        // Database connection parameters
        String url = "jdbc:mysql://localhost:3306/schedule";
        String usernameDB = "root";
        String passwordDB = "123456";

        try (Connection conn = DriverManager.getConnection(url, usernameDB, passwordDB)) {
            String sql = "SELECT * FROM message WHERE (sender_id = ? AND receiver_id = ?) OR (sender_id = ? AND receiver_id = ?) ORDER BY timestamp";
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setInt(1, senderId);
                pstmt.setInt(2, receiverId);
                pstmt.setInt(3, receiverId);
                pstmt.setInt(4, senderId);

                try (ResultSet rs = pstmt.executeQuery()) {
                    while (rs.next()) {
                        Message message = new Message(
                                rs.getInt("sender_id"),
                                rs.getInt("receiver_id"),
                                rs.getString("message"),
                                rs.getTimestamp("timestamp")
                        );
                        messages.add(message);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return messages;
    }
}

