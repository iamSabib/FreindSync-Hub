<%@ page import="com.hagil.eeservlet.FriendRequest" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pending Friend Requests</title>
</head>
<body>
<h1>Pending Friend Requests</h1>

<%-- Display pending friend requests --%>
<% List<FriendRequest> friendRequests = (List<FriendRequest>) request.getAttribute("friendRequests");
    if (friendRequests != null && !friendRequests.isEmpty()) { %>
<ul>
    <%-- Loop through each friend request and display details --%>
    <% for (FriendRequest friendRequest : friendRequests) { %>
    <li>
        <%= friendRequest.getSenderUsername() %> wants to be your friend
        <form action="ManageFriendRequestServlet" method="post">
            <input type="hidden" name="senderUsername" value="<%= friendRequest.getSenderUsername() %>">
            <input type="hidden" name="receiverUsername" value="<%= (String) session.getAttribute("username") %>">
            <button type="submit" name="action" value="accept">Accept</button>
            <button type="submit" name="action" value="reject">Reject</button>
        </form>
    </li>
    <% } %>
</ul>
<% } else { %>
<p>No pending friend requests</p>
<% } %>

</body>
</html>
