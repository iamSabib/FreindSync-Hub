<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home</title>
    <style>

        @font-face {
            font-family: 'Borel';
            src: url('font/Borel-Regular.ttf') format('truetype');
            font-weight: normal;
            font-style: normal;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #EDFFDE; /* Background color */
            color: #000000; /* Text and Graphics color */
            margin: 0;
            padding: 0;
            overflow-x: hidden;
        }

        header {
            text-align: center;
            margin-top: 20px;
            padding-bottom: 20px;
        }

        .logo-container {
            text-align: center;
            margin-bottom: 20px;
        }

        .logo {
            max-width: 235px; /* Adjust as needed */
            height: auto;
        }

        h1 {
            text-align: center;
            margin-top: 10px; /* Reduced margin */
            margin-bottom: 10px; /* Adjusted margin bottom for spacing */
            font-size: 34px;
            color: #BCEC7E; /* Darker green color */
            /*text-transform: uppercase;*/
            letter-spacing: 1.5px;
            -webkit-text-stroke: .1px #396909; /* Black outline */
            -webkit-text-fill-color: #BCEC7E; /* Fallback color */
            font-family: 'Borel', sans-serif; /* Funky font stack */
        }



        main {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
        }

        .user-actions, .check-available-friends {
            margin-bottom: 40px;
        }

        .user-actions h2, .check-available-friends h2 {
            text-align: center; /* Align h2 heading to the center */
            color: black; /* White text color */
            background-color: #BCEC7E; /* Background color */
            padding: 10px 20px; /* Add padding for better appearance */
            border-radius: 5px; /* Add border radius for rounded corners */
            width: 85%;
        }

        .user-actions h3, .check-available-friends h3 {
            text-align: center; /* Align h2 heading to the center */
            color: black; /* White text color */
            background-color: #BCEC7E; /* Background color */
            padding: 10px 20px; /* Add padding for better appearance */
            border-radius: 5px; /* Add border radius for rounded corners */
            width: 27%;
        }

        .action-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 20px; /* Adjust as needed for spacing */
        }

        .action-buttons {
            width: calc(100% - 5px); /* Adjust width to fit two buttons per row */
        }

        .action-buttons button {
            width: 80%;
            padding: 10px; /* Adjust padding as needed */
            margin: 0; /* Remove default margin */
        }


        ul {
            list-style-type: none;
            padding: 0;
            text-align: center;
        }

        ul li {
            display: inline-block;
            margin-right: 10px;
        }

        ul li form {
            display: inline-block;
        }

        label {
            display: block;
            margin-bottom: 5px;
        }

        select, input[type="text"] {
            padding: 8px;
            border-radius: 5px;
            border: 1px solid #757575;
            margin-bottom: 10px;
        }

        button {
            background-color: #BCEC7E; /* Black button */
            color: #000000; /* White text */
            border: none;
            padding: 8px 16px;
            border-radius: 5px;
            cursor: pointer;
            transition: all 0.3s; /* Smooth transition for button hover */
            margin-bottom: 10px;
        }

        button:hover {
            background-color: #757575; /* Dark gray on hover */
            transform: scale(1.05); /* Increase button size on hover */
        }

        footer {
            text-align: center;
            margin-top: 20px;
            padding: 10px 0;
            background-color: #BCEC7E; /* Container color */
            color: #000000; /* Text color */
            position: fixed;
            bottom: 0;
            left: 0;
            width: 100%;
        }

        footer p {
            margin: 0;
        }

        .message-container {
            position: relative;
            display: inline-block;
            text-align: center;
        }

        .message {
            position: absolute;
            top: 10px;
            right: -535px;
            /*right: -500px; /* Adjust as needed */
            color: green;
            font-size: 18px; /* Adjust as needed */
        }

    </style>
</head>
<body>
<header>
    <div class="logo-container">
        <img src="images/logo.png" alt="Your Logo" class="logo">
    </div>
    <h1>Connect -- Sync -- Collab</h1>
</header>

<main>
    <%-- Check if message attribute exists in request --%>
<%--    <c:if test="${not empty requestScope.message}">--%>
<%--        <div style="text-align: center; color: #000000; margin-bottom: 20px;">--%>
<%--                ${requestScope.message}--%>
<%--        </div>--%>
<%--    </c:if>--%>

<%--        <% String message = (String) request.getAttribute("message");--%>
<%--            if (message != null && !message.isEmpty()) { %>--%>
<%--        <div style="text-align: center; color: green; margin-bottom: 20px; font-size:28px; ">--%>
<%--        <p><%= message %></p>--%>
<%--            </div>--%>
<%--        <% request.setAttribute("message", null);--%>
<%--            } %>--%>

    <section class="user-actions">
        <h2>Dashboard</h2>
        <div class="action-row">
            <div class="action-buttons">
                <form action="ViewFriendListServlet" method="get">
                    <button type="submit">View Friend List</button>
                </form>
            </div>
            <div class="action-buttons">
                <form action="RequestFetcherServlet" method="get">
                    <button type="submit">Manage Requests</button>
                </form>
            </div>
        </div>
        <div class="action-row">
            <div class="action-buttons">
                <form action="SetScheduleServlet" method="get">
                    <button type="submit">Set Schedule</button>
                </form>
            </div>
            <div class="action-buttons">
                <form id="seeScheduleForm" action="SeeScheduleServlet" method="post">
                    <input type="hidden" name="friendUsername" value="<%= session.getAttribute("username") %>">
                    <button type="submit">See Schedule</button>
                </form>
            </div>
        </div>
    </section>


        <section class="check-available-friends">
            <h3>Send Friend Request</h3>
            <form action="SendFriendRequestServlet" method="post">
                <!-- Wrap input field and message in a container -->
                <div class="message-container">
                    <label for="friendUsername">Enter Friend's Username:</label>
                    <input type="text" id="friendUsername" name="friendUsername" required>
                    <!-- Display message here -->
                    <div class="message">
                        <% String message = (String) request.getAttribute("message");
                            if (message != null && !message.isEmpty()) {
                        %>
                        <p><%= message %></p>
                        <% request.setAttribute("message", null);
                        } %>
                    </div>
                </div>
                <!-- Adjust spacing as needed -->
                <button type="submit" style="margin-top: 10px;">Send Friend Request</button>
            </form>
        </section>

    <section class="check-available-friends">
        <h3>Check Available Friends</h3>
        <form action="CheckAvailableFriendsServlet" method="post">
            <label for="day">Select Day:</label>
            <select id="day" name="day">
                <option value="Saturday">Saturday</option>
                <option value="Sunday">Sunday</option>
                <option value="Monday">Monday</option>
                <option value="Tuesday">Tuesday</option>
                <option value="Wednesday">Wednesday</option>
                <option value="Thursday">Thursday</option>
            </select>
            <br>
            <label for="timeSlot">Select Time Slot:</label>
            <select id="timeSlot" name="timeSlot">
                <option value="8:00 - 9:20 am">8:00 - 9:20 am</option>
                <option value="9:30 - 10:50 am">9:30 - 10:50 am</option>
                <option value="11:00 am - 12:20 pm">11:00 am - 12:20 pm</option>
                <option value="12:30 - 1:50 pm">12:30 - 1:50 pm</option>
                <option value="2:00 - 3:20 pm">2:00 - 3:20 pm</option>
                <option value="3:30 - 4:50 pm">3:30 - 4:50 pm</option>
                <option value="5:00 - 6:20 pm">5:00 - 6:20 pm</option>
            </select>
            <br>
            <button type="submit">Find Available Friends</button>
        </form>
    </section>
</main>

<%--<footer>--%>
<%--    <p>&copy; Made by Me</p>--%>
<%--</footer>--%>

</body>
</html>
