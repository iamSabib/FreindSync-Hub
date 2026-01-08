package com.hagil.eeservlet;

import java.io.*;
import java.sql.*;
import java.util.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/SeeScheduleServlet")
public class SeeScheduleServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        //PrintWriter out = response.getWriter();

        // Retrieve the friend's username from the request parameter
        String friendUsername = request.getParameter("friendUsername");

        // Get the friend's schedule from the database
        Set<String> schedule = getFriendSchedule(friendUsername);

        // Forward the schedule data to the JSP page
        request.setAttribute("friendSchedule", schedule);
        request.setAttribute("userSchedule", friendUsername);
        RequestDispatcher dispatcher = request.getRequestDispatcher("friend_schedule.jsp");
        dispatcher.forward(request, response);
    }

    private Set<String> getFriendSchedule(String friendUsername) {
        Set<String> schedule = new HashSet<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            // Connect to your database
            String url = "jdbc:mysql://localhost:3306/schedule";
            String username = "root";
            String password = "123456";
            conn = DriverManager.getConnection(url, username, password);

            String sql = "SELECT class_times FROM user WHERE username = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, friendUsername);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                String classTimes = rs.getString("class_times");
                // Split the class times string and add each time slot to the schedule set
                if (classTimes != null){
                    String[] timeSlots = classTimes.split(",");
                    schedule.addAll(Arrays.asList(timeSlots));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            // Close the database resources
            try {
                if (rs != null)
                    rs.close();
                if (pstmt != null)
                    pstmt.close();
                if (conn != null)
                    conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        return schedule;
    }
}
