<%@ page import="java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pending Friend Requests</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #EDFFDE; /* Background color */
            color: #000000; /* Text and Graphics color */
            margin: 0;
            padding: 0;
        }

        h1 {
            text-align: center;
            margin-top: 20px;
        }

        table {
            width: 80%;
            margin: 20px auto;
            border-collapse: collapse;
        }

        th, td {
            border: 1px solid #000000; /* Border color */
            padding: 10px;
            text-align: center;
        }

        th {
            background-color: #BCEC7E; /* Container color */
        }

        tr:nth-child(even) {
            background-color: #e8f5e9; /* Lighter row color */
        }

        tr:nth-child(odd) {
            background-color: #c8e6c9; /* Slightly darker row color */
        }

        .action-buttons form {
            display: inline-block;
            margin-right: 5px;
        }

        .action-buttons form button[type="submit"] {
            color: #ffffff; /* Button text color */
            border: none;
            padding: 8px 15px;
            border-radius: 5px;
            cursor: pointer;
            transition: all 0.3s; /* Smooth transition for size and color change */
        }

        .action-buttons form button[type="submit"]:hover {
            transform: scale(1.10); /* Increase button size on hover */
        }

        .action-buttons form button[type="submit"].accept {
            background-color: rgb(16, 148, 25); /* Green color for Accept button */
        }

        .action-buttons form button[type="submit"].delete {
            background-color: #ee574e; /* Red color for Delete button */
        }
    </style>
</head>
<body>
<h1>Pending Friend Requests</h1>

<%-- Display pending friend requests --%>
<% if (request.getAttribute("pendingRequests") != null) { %>
<table>
    <tr>
        <th>Sender</th>
        <th>Receiver</th>
        <th>Status</th>
        <th>Action</th>
    </tr>
    <%-- Loop through pending requests and display each --%>
    <% for (String[] pendingRequest : (List<String[]>) request.getAttribute("pendingRequests")) { %>
    <tr>
        <td><%= pendingRequest[0] %></td>
        <td><%= pendingRequest[1] %></td>
        <td><%= pendingRequest[2] %></td>
        <td class="action-buttons">
            <form action="ManageFriendRequestServlet" method="post">
                <input type="hidden" name="action" value="accept">
                <input type="hidden" name="senderUsername" value="<%= pendingRequest[0] %>">
                <input type="hidden" name="receiverUsername" value="<%= pendingRequest[1] %>">
                <button type="submit" class="accept">Accept</button>
            </form>
            <form action="ManageFriendRequestServlet" method="post">
                <input type="hidden" name="action" value="delete">
                <input type="hidden" name="senderUsername" value="<%= pendingRequest[0] %>">
                <input type="hidden" name="receiverUsername" value="<%= pendingRequest[1] %>">
                <button type="submit" class="delete">Delete</button>
            </form>
        </td>
    </tr>
    <% } %>
</table>
<% } else { %>
<p>No pending friend requests</p>
<% } %>

</body>
</html>
