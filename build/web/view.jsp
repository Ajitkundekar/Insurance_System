<%-- 
    Document   : view
    Created on : May 4, 2023, 7:58:55 PM
    Author     : ajit
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Hello World!</h1>
        <button id="myButton" disabled>Click me</button>
        <script>
            const button = document.getElementById("myButton");
const futureDate = new Date("2039-01-01"); // set the future date
const today = new Date(); // get today's date
const daysDifference = Math.floor((futureDate - today) / (1000 * 60 * 60 * 24)); // calculate the difference in days

if (daysDifference <= 0) {
  button.disabled = false; // enable the button if the future date has passed
}
        </script>
    </body>
</html>
