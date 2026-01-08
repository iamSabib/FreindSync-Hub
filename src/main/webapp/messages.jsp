<%@ page import="com.hagil.eeservlet.Message" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Messages</title>
    <style>
        body {
            background-color: #EDFFDE; /* Background color */
            color: #000000; /* Text and Graphics color */
            font-family: Arial, sans-serif;
        }
        .center {
            text-align: center;
        }
        .chat-container {
            width: 70%; /* Adjusted width for the central message container */
            margin: 20px auto;
        }

        .chat {
            margin: 20px;
            padding: 20px;
            border: 1px solid #000000; /* Black border */
            border-radius: 5px;
            background-color: #BCEC7E; /* Container color */
            display: flex;
            flex-direction: column; /* Display messages in a column */
        }

        .message {
            margin-bottom: 10px;
            padding: 10px;
            border-radius: 5px;
        }

        .sender.message {
            background-color: #d0ffff; /* Light orange for sender messages */
            align-self: flex-end; /* Align sender messages to the right */
        }

        .receiver.message {
            background-color: #EDFFDE; /* Light gray for receiver messages */
            align-self: flex-start; /* Align receiver messages to the left */
        }

        form {
            margin-top: 20px;
            width: 67%; /* Adjusted width for the bottom message box */
            margin: 20px auto;
        }

        textarea {
            width: calc(100% - 20px); /* Adjusted width for the textarea */
            padding: 10px;
            border: 1px solid #000000; /* Black border */
            border-radius: 5px;
            resize: none; /* Disable textarea resizing */
        }

        input[type="submit"] {
            background-color: #000000; /* Black button */
            color: #FFFFFF; /* White text */
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: #757575; /* Dark gray on hover */
        }

        .floating-button {
            position: fixed;
            bottom: 20px;
            right: 40px;
            background-color: #000000;
            color: #ffffff;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            text-align: center;
            line-height: 40px;
            cursor: pointer;
        }

        .floating-button::before {
            content: "\25BC"; /* Unicode for downward pointing arrow */
            font-size: 20px;
        }
    </style>
</head>
<body>
<div class="center">
    <h2>Messages with <%= request.getAttribute("receiverUsername") %></h2>
</div>
<div class="chat-container">
    <div class="chat">
        <%
            List<Message> messages = (List<Message>) request.getAttribute("messages");
            int loggedInUserId = (int) request.getAttribute("senderId");
            String senderName = (String) request.getAttribute("senderName");
            String receiverUsername = (String) request.getAttribute("receiverUsername");
            for (Message message : messages) {
                int messageSenderId = message.getSenderId();
                String messageText = message.getMessage();
                String displayName = "";
                String cssClass = "";
                if (messageSenderId == loggedInUserId) {
                    displayName = senderName;
                    cssClass = "sender";
                } else {
                    displayName = receiverUsername;
                    cssClass = "receiver";
                }
        %>
        <div class="message <%= cssClass %>">
            <%= displayName %>: <%= messageText %>
        </div>
        <% } %>
    </div>
</div>
<form action="PostMessageServlet" method="post">
    <textarea name="message" placeholder="Type your message here..."></textarea><br>
    <input type="hidden" name="senderId" value="<%= request.getAttribute("senderId") %>">
    <input type="hidden" name="receiverId" value="<%= request.getAttribute("receiverId") %>">
    <input type="hidden" name="receivername" value="<%= request.getAttribute("receiverUsername") %>">
    <input type="submit" value="Send">
</form>

<div class="floating-button" onclick="scrollToBottom()"></div>

<script>
    function scrollToBottom() {
        window.scrollTo({
            top: document.body.scrollHeight,
            behavior: 'smooth'
        });
    }
</script>

</body>
</html>
