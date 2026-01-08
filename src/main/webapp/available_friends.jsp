<%@ page import="java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Available Friends</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #EDFFDE;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            min-height: 100vh;
        }

        .container {
            width: 80%;
            background-color: #BCEC7E;
            padding: 20px;
            border-radius: 10px;
            margin-top: 50px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        .logo {
            width: 150px; /* Adjust width as needed */
            margin-bottom: 20px; /* Adjust margin as needed */
        }

        h2 {
            color: #000000;
            margin-top: 30px;
        }

        ul {
            list-style-type: none;
            padding: 0;
            margin: 0;
        }

        li {
            margin-bottom: 10px;
            background-color: #FFFFFF;
            padding: 10px;
            border-radius: 5px;
        }

        .no-friends {
            color: #074f0d;
            margin-top: 20px;
        }
    </style>
</head>
<body>
<div class="container">
    <img src="images/logo.png" alt="Logo" class="logo">
    <h2>Available Friends</h2>
    <ul>
        <% if (request.getAttribute("availableFriends") != null) {
            List<String> availableFriends = (List<String>) request.getAttribute("availableFriends");
            if (availableFriends.isEmpty()) { %>
        <p class="no-friends">No friends are available at the current time.</p>
        <% } else {
            for (String friend : availableFriends) { %>
        <li><%= friend %></li>
        <% }
        }
        } %>
    </ul>
</div>
</body>
</html>
