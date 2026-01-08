package com.hagil.eeservlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "RequestFetcherServlet", urlPatterns = { "/RequestFetcherServlet" })
public class RequestFetcherServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = (String) request.getSession().getAttribute("username");
        if (username == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<String[]> pendingRequests = fetchPendingRequests(username);

        request.setAttribute("pendingRequests", pendingRequests);

        request.getRequestDispatcher("pendingRequests.jsp").forward(request, response);
    }

    private List<String[]> fetchPendingRequests(String username) {
        List<String[]> pendingRequests = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/schedule", "root", "123456");

            String sql = "SELECT * FROM FriendRequests WHERE receiver_username = ? AND status = 'pending'";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
//            pstmt.setString(2, username);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                String senderUsername = rs.getString("sender_username");
                String receiverUsername = rs.getString("receiver_username");
                String status = rs.getString("status");
                String[] request = {senderUsername, receiverUsername, status};
                pendingRequests.add(request);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) {
                    rs.close();
                }
                if (pstmt != null) {
                    pstmt.close();
                }
                if (conn != null) {
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return pendingRequests;
    }
}
