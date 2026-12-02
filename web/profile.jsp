<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.ProfileBean"%>
<%@page import="servlet.ProfileServlet"%>
<%
    ProfileBean p = (ProfileBean) request.getAttribute("profile");
    String error = (String) request.getAttribute("error");
    String msg = request.getParameter("msg");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <h1>My Profile</h1>

        <% if (error != null) { %>
            <div class="alert alert-error"><%= ProfileServlet.esc(error) %></div>
            <a class="btn" href="javascript:history.back()">&larr; Go Back</a>
        <% } else if (p != null) { %>
            <% if ("saved".equals(msg)) { %>
                <div class="alert alert-ok">Profile saved successfully.</div>
            <% } else if ("updated".equals(msg)) { %>
                <div class="alert alert-ok">Profile updated successfully.</div>
            <% } %>

            <div class="profile-row"><span class="label">Name</span>
                <span class="value"><%= ProfileServlet.esc(p.getName()) %></span></div>

            <div class="profile-row"><span class="label">Student ID</span>
                <span class="value"><%= ProfileServlet.esc(p.getStudentID()) %></span></div>

            <div class="profile-row"><span class="label">Programme</span>
                <span class="value"><%= ProfileServlet.esc(p.getProgramme()) %></span></div>

            <div class="profile-row"><span class="label">Email</span>
                <span class="value"><%= ProfileServlet.esc(p.getEmail()) %></span></div>

            <div class="profile-row"><span class="label">Hobbies</span>
                <span class="value"><%= ProfileServlet.esc(p.getHobbies()) %></span></div>

            <div class="profile-row"><span class="label">Short Self-Introduction</span>
                <span class="value"><%= ProfileServlet.esc(p.getIntroduction()) %></span></div>

            <a class="btn" href="ProfileServlet?action=list">View All Profiles</a>
            <a class="btn btn-alt" href="index.html">&larr; Back to Form</a>
        <% } %>
    </div>
</body>
</html>