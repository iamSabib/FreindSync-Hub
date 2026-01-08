package com.hagil.eeservlet;

import java.io.*;
import java.sql.*;
import java.util.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateScheduleServlet")
public class UpdateScheduleServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");

        // Retrieve selected slots from request parameter
        String[] selectedSlotsArray = request.getParameterValues("selectedSlots");

        // Check if selectedSlotsArray is null
        if (selectedSlotsArray == null) {
            // Handle case when no checkboxes are selected
            // For example, redirect back to the schedule page with an error message
            response.sendRedirect("schedule.jsp?error=noSelection");
            return;
        }

        // Convert array to set
        Set<String> selectedSlots = new HashSet<>();
        for (String slot : selectedSlotsArray) {
            selectedSlots.add(slot);
        }

        // Update schedule in the database
        updateSchedule(selectedSlots, username);

        // Redirect back to the schedule page or any other appropriate page
        response.sendRedirect("schedule.jsp");
    }

    private void updateSchedule(Set<String> selectedSlots, String username) {
        // Perform database update here
        // Example: Update user's schedule slots in the 'user' table
        try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/schedule", "root",
                "123456")) {
            // SQL query to update class_times for the current user
            String sql = "UPDATE user SET class_times = ? WHERE username = ?";
            // Convert set to string and set parameters
            String classTimes = String.join(",", selectedSlots);
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setString(1, classTimes);
                pstmt.setString(2, username);
                pstmt.executeUpdate();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            // Handle database error
        }
    }
}