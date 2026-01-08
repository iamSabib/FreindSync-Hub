<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Friend List</title>
    <style>
        body {
            background-color: #EDFFDE; /* Background color */
            color: #000000; /* Text and Graphics color */
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }

        .logo-container {
            text-align: center;
            margin-top: 20px;
            padding-bottom: 40px;
        }

        .logo {
            max-width: 200px; /* Adjust as needed */
            height: auto;
        }

        h2 {
            text-align: center;
            margin-top: 10px; /* Reduced margin */
            margin-bottom: 20px; /* Added margin bottom for spacing */
            font-size: 38px;
            color: #BCEC7E;/*#2E7D32; /* Darker green color */
            text-transform: uppercase;
            letter-spacing: 2px;
            -webkit-text-stroke: 1px black; /* Black outline */
            -webkit-text-fill-color:#BCEC7E; /*#2E7D32; /* Fallback color */
        }

        table {
            width: 60%;
            border-collapse: collapse;
            margin: 20px auto;
            margin-top: 10px; /* Added margin top for spacing */
            border: 2px solid #000000; /* Border color */
            border-radius: 10px;
        }

        th, td {
            border: 1px solid #000000; /* Border color */
            padding: 10px;
            text-align: center;
        }

        th {
            background-color: #BCEC7E; /* Container color */
        }

        .action-buttons form {
            display: inline-block;
            margin-right: 10px; /* Adjust the margin as needed */
        }

        button {
            background-color: #BCEC7E; /* Black button */
            color: #000000; /* White text */
            border: none;
            padding: 8px 16px;
            border-radius: 5px;
            cursor: pointer;
            transition: all 0.3s; /* Smooth transition for size change */
        }

        button:hover {
            background-color: #757575; /* Dark gray on hover */
            transform: scale(1.05); /* Increase button size on hover */
        }
    </style>
</head>
<body>
<div class="logo-container">
    <img src="images/logo.png" alt="Your Logo" class="logo">
</div>
<h2>Friend List</h2>
<table>
    <tr>
        <th>Friend Username</th>
        <th>Actions</th>
    </tr>
    <%
        List<String> friendList = (List<String>) request.getAttribute("friendList");
        for (String friend : friendList) {
    %>
    <tr>
        <td><%= friend %></td>
        <td class="action-buttons">
            <form action="SendMessageServlet" method="post">
                <input type="hidden" name="receiverUsername" value="<%= friend %>">
                <button type="submit" name="action" value="message">Message</button>
            </form>
            <form action="SeeScheduleServlet" method="post">
                <input type="hidden" name="friendUsername" value="<%= friend %>">
                <button type="submit" name="action" value="checkSchedule">Check Schedule</button>
            </form>
            <form action="MatchScheduleServlet" method="post">
                <input type="hidden" name="friendUsername" value="<%= friend %>">
                <button type="submit" name="action" value="matchFreeTime">Match Free Time</button>
            </form>
        </td>
    </tr>
    <% } %>
</table>
</body>
</html>
