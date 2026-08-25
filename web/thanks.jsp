<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Murach's Java Servlets and JSP</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css">
</head>
<body>
    <img src="images/murach.png" alt="Murach logo" width="180">

    <h1>Thanks for taking our survey!</h1>
    <p>Here is the information that you entered:</p>

    <h2>Your Information:</h2>
    <label>First Name:</label>
    <span>${user.firstName != null ? user.firstName : param.firstName}</span><br><br>

    <label>Last Name:</label>
    <span>${user.lastName != null ? user.lastName : param.lastName}</span><br><br>

    <label>Email:</label>
    <span>${user.email != null ? user.email : param.email}</span><br><br>

    <label>Date of Birth:</label>
    <span>${param.DateofBirthday}</span><br><br>

    <h2>Survey Responses:</h2>
    <label>Heard from:</label>
    <span>${param.Choosetopic != null ? param.Choosetopic : "Not specified"}</span><br><br>

        <label>Announcements:</label>
        <span>
            ${param.c1 != null ? "• Would like special offers" : ""}
            ${param.c1 != null && param.c2 != null ? "<br><label>&nbsp;</label>" : ""}
            ${param.c2 != null ? "• Send email announcements" : ""}
            ${param.c1 == null && param.c2 == null ? "None selected" : ""}
        </span><br><br>

    <label>Contact via:</label>
    <span>
        <%-- Lấy giá trị của dropdown select --%>
        ${param.option == '1' ? 'Email or postal email' : param.option}
    </span><br><br>

    <p>To enter another survey, click on the Return button below.</p>
    <form action="emailList" method="post">
        <input type="hidden" name="action" value="join">
        <input type="submit" value="Return">
    </form>
</body>
</html>
