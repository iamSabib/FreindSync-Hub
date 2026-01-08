package com.hagil.eeservlet;

import java.io.*;
import java.sql.*;
import java.util.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/MatchScheduleServlet")
public class MatchScheduleServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");

        // Retrieve the current user's username from the session
        String username = (String) request.getSession().getAttribute("username");

        // Retrieve the friend's username from the request parameter
        String friendUsername = request.getParameter("friendUsername");

        // Get the current user's schedule from the database
        Set<String> currentUserSchedule = getUserSchedule(username);
        //System.out.println(currentUserSchedule);
        // Get the friend's schedule from the database
        Set<String> friendSchedule = getUserSchedule(friendUsername);
        //System.out.println(friendSchedule);
        // Find the common time slots between the current user's and friend's schedules
        Set<String> matchedSchedule = null;
        System.out.println("currentUserSchedule: " + currentUserSchedule);
        System.out.println("friendSchedule: " + friendSchedule);
        if (!friendSchedule.isEmpty() && !currentUserSchedule.isEmpty()) {
            matchedSchedule = findCommonTimeSlots(currentUserSchedule, friendSchedule);
            // request.setAttribute("Culprit", "You");
        } else if (friendSchedule.isEmpty() && currentUserSchedule.isEmpty()) {
            request.setAttribute("Culprit", "Both your friend " + friendUsername + " and you(" + username + ") have not set your schedules");
        } else if (friendSchedule.isEmpty()) {
            request.setAttribute("Culprit", "Your friend "+friendUsername+" has not set their schedule");
        } else {
            request.setAttribute("Culprit", "You (" + username + ") have yet to set your schedule");
        }
        System.out.println("mathced " + matchedSchedule);
        // Forward the matched schedule data to the JSP page
        request.setAttribute("matchedSchedule", matchedSchedule);
        RequestDispatcher dispatcher = request.getRequestDispatcher("matched_schedule.jsp");
        dispatcher.forward(request, response);
    }

    private Set<String> getUserSchedule(String username) {
        Set<String> schedule = new HashSet<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            // Connect to your database
            String url = "jdbc:mysql://localhost:3306/schedule";
            String dbUsername = "root";
            String password = "123456";
            conn = DriverManager.getConnection(url, dbUsername, password);

            // Query to retrieve the user's schedule
            String sql = "SELECT class_times FROM user WHERE username = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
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

//    private Set<String> findCommonTimeSlots(Set<String> schedule1, Set<String> schedule2) {
//        // Create a new set to store the common time slots
//        Set<String> commonTimeSlots = new HashSet<>();
//        // Iterate over each time slot in schedule1
//        for (String timeSlot : schedule1) {
//            // If the time slot is also present in schedule2, add it to the commonTimeSlots set
//            if (schedule2.contains(timeSlot)) {
//                commonTimeSlots.add(timeSlot);
//            }
//        }
//        return commonTimeSlots;
//    }
private Set<String> findCommonTimeSlots(Set<String> schedule1, Set<String> schedule2) {
    // Create a new set to store the combined time slots from both schedules
    Set<String> combinedTimeSlots = new HashSet<>();

    // Add all time slots from schedule1 to the combined set
    combinedTimeSlots.addAll(schedule1);

    // Add all time slots from schedule2 to the combined set
    combinedTimeSlots.addAll(schedule2);

    return combinedTimeSlots;
}

}
