package com.hagil.eeservlet;

import java.io.*;
import java.sql.*;
import java.util.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/CheckAvailableFriendsServlet")
public class CheckAvailableFriendsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String day = request.getParameter("day");
        String timeSlot = request.getParameter("timeSlot");
        int timeSlotValue = getTimeSlotValue(timeSlot, day);
        String currentUsername = (String) request.getSession().getAttribute("username");
        List<String> availableFriends = getAvailableFriends(currentUsername, day, timeSlotValue);

        // Set availableFriends as a request attribute
        request.setAttribute("availableFriends", availableFriends);

        // Forward the request to available_friends.jsp
        RequestDispatcher dispatcher = request.getRequestDispatcher("available_friends.jsp");
        dispatcher.forward(request, response);
    }

    private int getTimeSlotValue(String timeSlot, String day) {
        // Define the time slot values based on the day
        Map<String, Integer> timeSlotValues = new HashMap<>();
        timeSlotValues.put("Saturday", 0);
        timeSlotValues.put("Sunday", 7);
        timeSlotValues.put("Monday", 14);
        timeSlotValues.put("Tuesday", 21);
        timeSlotValues.put("Wednesday", 28);
        timeSlotValues.put("Thursday", 35);

        // Define the time slots for each day
        String[] timeSlots = {"8:00 - 9:20 am", "9:30 - 10:50 am", "11:00 am - 12:20 pm",
                "12:30 - 1:50 pm", "2:00 - 3:20 pm", "3:30 - 4:50 pm", "5:00 - 6:20 pm"};

        // Find the index of the selected time slot
        int index = Arrays.asList(timeSlots).indexOf(timeSlot);

        // Calculate the time slot value based on the day and index
        return timeSlotValues.get(day) + index + 1;
    }

    private List<String> getAvailableFriends(String currentUsername, String day, int timeSlotValue) {
        List<String> availableFriends = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            // Connect to your database
            String url = "jdbc:mysql://localhost:3306/schedule";
            String username = "root";
            String password = "123456";
            conn = DriverManager.getConnection(url, username, password);

            String sql = "SELECT friend_name " +
                    "FROM (" +
                    "    SELECT user2_id AS friend_name " +
                    "    FROM friendship " +
                    "    WHERE user1_id = ? " +
                    "    UNION " +
                    "    SELECT user1_id AS friend_name " +
                    "    FROM friendship " +
                    "    WHERE user2_id = ? " +
                    ") AS friends " +
                    "JOIN user ON friends.friend_name = user.username " +
                    "WHERE NOT FIND_IN_SET(?, class_times)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, currentUsername);
            pstmt.setString(2, currentUsername);
            pstmt.setInt(3, timeSlotValue);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                String friendName = rs.getString("friend_name");
                availableFriends.add(friendName);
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

        return availableFriends;
    }
}
