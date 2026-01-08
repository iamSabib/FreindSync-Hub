<%@ page import="java.util.Set" %>
<%@ page import="java.util.HashSet" %>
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
            width: 80%;
            padding-bottom: 50px;
        }
        .logo {
            margin: 0 auto 20px;
            text-align: center;
        }
        table {
            border-collapse: collapse;
            width: 85%;
            margin: 0 auto;
        }
        th, td {
            border: 1px solid black;
            padding: 10px;
            text-align: center;
            background-color: #dafdd6;
        }
        th.day-slot, td.time-slot {
            background-color: #C5D27A; /* Dark green */
        }
        th.day-slot {
            background-color: #C5D27A; /* Dark green */
            color: #000000; /* White text */
        }
        td.slot.selected {
            background-color: #f3a9a9; /* Lighter red */
        }

    </style>
</head>
<body>
<div class="container">
    <div class="logo">
        <img src="images/logo.png" alt="Logo" width="200">
    </div>
    <h2>Conflict Schedule</h2>
    <table>
        <thead>
        <tr>
            <th class="day-slot">Time Slot</th>
            <th class="day-slot">Saturday</th>
            <th class="day-slot">Sunday</th>
            <th class="day-slot">Monday</th>
            <th class="day-slot">Tuesday</th>
            <th class="day-slot">Wednesday</th>
            <th class="day-slot">Thursday</th>
        </tr>
        </thead>
        <tbody>
        <% String[] timeSlots = {"8:00 - 9:20 am", "9:30 - 10:50 am", "11:00 am - 12:20 pm", "12:30 - 1:50 pm", "2:00 - 3:20 pm", "3:30 - 4:50 pm", "5:00 - 6:20 pm"};
            Set<Integer> friendSchedule = new HashSet<>();
            Set<String> friendScheduleStrings = (Set<String>) request.getAttribute("matchedSchedule");
            if (friendScheduleStrings != null && !friendScheduleStrings.isEmpty()) {
                for (String slotIndexString : friendScheduleStrings) {
                    friendSchedule.add(Integer.parseInt(slotIndexString));
                }
                for (int i = 0; i < 7; i++) {
        %>
        <tr>
            <td class="time-slot"><%= timeSlots[i] %></td>
            <% for (int j = 0; j < 6; j++) { %>
            <% int slotIndex = (j * 7) + i + 1; %>
            <td class="slot <% if (friendSchedule.contains(slotIndex)) { %>selected<% } %>"></td>
            <% } %>
        </tr>
        <% }
        } else {
            // If matchedSchedule is null, display the message stored in Culprit
        %>
        <tr>
            <td colspan="7"><%= request.getAttribute("Culprit") %></td>
        </tr>
        <% }
        %>
        </tbody>
    </table>
</div>
</body>
</html>
