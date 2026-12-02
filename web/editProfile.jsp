<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.ProfileBean"%>
<%@page import="servlet.ProfileServlet"%>
<%
    ProfileBean p = (ProfileBean) request.getAttribute("profile");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Profile</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <h1>Edit Profile</h1>
        <form action="ProfileServlet" method="post">
            <input type="hidden" name="action" value="update">

            <label for="name">Name</label>
            <input type="text" id="name" name="name" maxlength="100"
                   value="<%= ProfileServlet.esc(p.getName()) %>" required>

            <label for="studentId">Student ID (cannot be changed)</label>
            <input type="text" id="studentId" name="studentId"
                   value="<%= ProfileServlet.esc(p.getStudentID()) %>" readonly>

            <label for="programme">Programme</label>
            <input type="text" id="programme" name="programme" maxlength="100"
                   value="<%= ProfileServlet.esc(p.getProgramme()) %>" required>

            <label for="email">Email</label>
            <input type="email" id="email" name="email" maxlength="100"
                   value="<%= ProfileServlet.esc(p.getEmail()) %>" required>

            <label for="hobbies">Hobbies</label>
            <input type="text" id="hobbies" name="hobbies" maxlength="255"
                   value="<%= ProfileServlet.esc(p.getHobbies()) %>" required>

            <label for="intro">Short Self-Introduction</label>
            <textarea id="intro" name="intro" rows="5" maxlength="500" required><%= ProfileServlet.esc(p.getIntroduction()) %></textarea>

            <button type="submit">Update Profile</button>
        </form>
        <a class="btn btn-alt" href="ProfileServlet?action=list">Cancel</a>
    </div>
</body>
</html>