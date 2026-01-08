<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login or Register</title>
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
      color: #000000; /* Text color */
      margin: 0;
      padding: 0;
    }

    h1 {
      text-align: center;
      margin-top: 15px;
      margin-bottom: 30px;
      font-size: 30px;
      font-family: 'Borel', sans-serif;
      color: #689F38; /* Heading color */
    }

    .logo {
      max-width: 180px;
      height: auto;
      display: block;
      margin: 0 auto;
      margin-bottom: 20px;
    }

    form {
      max-width: 300px;
      margin: 0 auto;
      padding: 20px;
      background-color: #ffffff; /* Form background color */
      border-radius: 10px;
      box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1); /* Box shadow for form */
    }

    label {
      display: block;
      margin-bottom: 10px;
      color: #757575; /* Label color */
    }

    input[type="text"],
    input[type="password"],
    input[type="submit"] {
      width: calc(100% - 22px); /* Adjusted width */
      padding: 10px;
      margin-bottom: 20px;
      border-radius: 5px;
      border: 1px solid #BCEC7E; /* Input border color */
      transition: border-color 0.3s; /* Smooth transition for border color */
    }

    input[type="submit"] {
      background-color: #689F38; /* Submit button background color */
      color: #ffffff; /* Submit button text color */
      font-weight: bold;
      border: none;
      cursor: pointer;
      transition: background-color 0.3s; /* Smooth transition for background color */
      width: 100%; /* Button width */
    }

    input[type="submit"]:hover {
      background-color: #4CAF50; /* Darker green color on hover */
    }

    input[type="text"]:focus,
    input[type="password"]:focus {
      outline: none;
      border-color: #4CAF50; /* Green border color on focus */
    }

    .button-container {
      display: flex;
      justify-content: center;
    }
  </style>
</head>
<body>
<h1><img src="images\logo.png" alt="Logo" class="logo">Welcome human !!!</h1>
<%-- Check if message attribute exists in request --%>
<c:if test="${not empty requestScope.message}">
  <div style="text-align: center; color: green; margin-bottom: 20px;">
      ${requestScope.message}
  </div>
</c:if>
<form action="LoginServlet" method="post">
  <label for="username">Username:</label>
  <input type="text" id="username" name="username" required>
  <label for="password">Password:</label>
  <input type="password" id="password" name="password" required>
  <div class="button-container">
    <input type="submit" value="Login">
  </div>
</form>
<br>
<form action="registration.jsp" method="get">
  <div class="button-container">
    <input type="submit" value="Register">
  </div>
</form>
</body>
</html>
