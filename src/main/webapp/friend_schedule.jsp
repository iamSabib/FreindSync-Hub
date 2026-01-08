<%@ page import="java.util.Set" %>
<%@ page import="java.util.HashSet" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Friend's Schedule</title>
    <style>
        body {
            background-color: #EDFFDE;
            color: #000000;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        .container {
            background-color: #BCEC7E;
            padding: 20px;
            border-radius: 10px;
            margin: 50px auto;
            text-align: center;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            width: 80%; /* Adjusted width */
            padding-bottom: 50px; /* Added padding to the bottom */
        }
        .logo {
            margin: 0 auto 20px;
            text-align: center;
        }
        table {
            border-collapse: collapse;
            width: 85%; /* Full width */
            margin: 0 auto;
        }
        th, td {
            border: 1px solid black;
            padding: 10px;
            text-align: center;
            background-color: #dafdd6; /* Light green */
        }
        th:first-child,
        td:first-child {
            background-color: #c5d27a; /* Dark green */
        }
        tr:first-child th {
            background-color: #c5d27a; /* Dark green */
        }
        .selected {
            background-color: #689F38; /* Darker green */
        }
    </style>
</head>
<body>
<div class="container">
    <div class="logo">
        <img src="images/logo.png" alt="Logo" width="200">
    </div>
    <h2><%= request.getAttribute("userSchedule") %>'s Schedule</h2>
    <table>
        <thead>
        <tr>
            <th>Time Slot</th>
            <th>Saturday</th>
            <th>Sunday</th>
            <th>Monday</th>
            <th>Tuesday</th>
            <th>Wednesday</th>
            <th>Thursday</th>
        </tr>
        </thead>
        <tbody>
        <% String[] timeSlots = {"8:00 - 9:20 am", "9:30 - 10:50 am", "11:00 am - 12:20 pm", "12:30 - 1:50 pm", "2:00 - 3:20 pm", "3:30 - 4:50 pm", "5:00 - 6:20 pm"};
            Set<Integer> friendSchedule = new HashSet<>();
            Set<String> friendScheduleStrings = (Set<String>) request.getAttribute("friendSchedule");
            if (friendScheduleStrings != null && !friendScheduleStrings.isEmpty()) {
                for (String slotIndexString : friendScheduleStrings) {
                    friendSchedule.add(Integer.parseInt(slotIndexString));
                }
            }
            if (!friendSchedule.isEmpty()) {
                for (String timeSlot : timeSlots) {
        %>
        <tr>
            <td><%= timeSlot %></td>
            <% for (int j = 0; j < 6; j++) { %>
            <td class="slot"></td>
            <% } %>
        </tr>
        <% }
            for (Integer slotIndex : friendSchedule) {
                int rowIndex = (slotIndex - 1) % 7 + 1;    // / 7;
                int colIndex = (slotIndex -1) / 7 + 1;    //% 7 + 1;
        %>
        <script>
            document.querySelectorAll('tr')[<%= rowIndex %>].querySelectorAll('td')[<%= colIndex %>].classList.add('selected');
        </script>
        <% }
        } else { %>
        <tr>
            <td colspan="7">No schedule available for <%= request.getAttribute("userSchedule") %></td>
        </tr>
        <% } %>
        </tbody>
    </table>
</div>
</body>
</html>
