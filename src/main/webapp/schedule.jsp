<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Schedule</title>
    <style>
        body {
            background-color: #EDFFDE; /* Background color */
            color: #000000; /* Text and Graphics color */
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }

        h2 {
            text-align: center;
            margin-top: 20px;
        }

        table {
            border-collapse: collapse;
            width: 80%;
            margin: 20px auto;
        }

        th, td {
            border: 1px solid #000000; /* Border color */
            padding: 10px;
            text-align: center;
        }

        th {
            background-color: #BCEC7E; /* Container color */
        }

        th:first-child,
        td:first-child {
            background-color: #BCEC7E; /* Same color as 0th row */
        }

        td.selected {
            background-color: #FFFF99; /* Light yellow */
        }

        #updateBtn {
            margin-top: 20px;
            background-color: #BCEC7E; /* Black button */
            color: #000000; /* White text */
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            display: block;
            margin: 20px auto;
        }

        #updateBtn:hover {
            background-color: #757575; /* Dark gray on hover */
        }
    </style>
</head>
<body>
<h2>Set Schedule</h2>
<form action="UpdateScheduleServlet" method="post">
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
        <%
            // Define time slots
            String[] timeSlots = {"8:00 - 9:20 am", "9:30 - 10:50 am", "11:00 am - 12:20 pm", "12:30 - 1:50 pm", "2:00 - 3:20 pm", "3:30 - 4:50 pm", "5:00 - 6:20 pm"};
            // Define starting values for each day
            int[] startingValues = {1, 8, 15, 22, 29, 36, 43};
            for (int j = 0; j < timeSlots.length; j++) { %>
        <tr>
            <td><%= timeSlots[j] %></td>
            <% for (int i = 0; i < 6; i++) { // Loop only through 6 days %>
            <td class="slot" data-day="<%= i + 1 %>" data-value="<%= startingValues[i] + j %>"></td> <!-- Remove <%= startingValues[i] + j %> -->
            <% } %>
        </tr>
        <% } %>
        </tbody>
    </table>
    <input type="hidden" id="selectedSlotsInput" name="selectedSlots" />
    <button id="updateBtn" type="submit">Update Schedule</button>
</form>

<script>
    const slots = document.querySelectorAll('.slot');
    slots.forEach(slot => {
        slot.addEventListener('click', () => {
            slot.classList.toggle('selected');
        });
    });

    // Add an event listener to the form to submit the selected slots
    const form = document.querySelector('form');
    form.addEventListener('submit', () => {
        const selectedSlots = document.querySelectorAll('.selected');
        const selectedSlotValues = Array.from(selectedSlots).map(slot => slot.dataset.value);
        // Set the value of a hidden input field with the selected slots
        document.querySelector('#selectedSlotsInput').value = selectedSlotValues.join(',');
    });
</script>
</body>
</html>
