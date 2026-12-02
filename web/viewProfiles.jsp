<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.ProfileBean"%>
<%@page import="servlet.ProfileServlet"%>
<%
    List<ProfileBean> profiles = (List<ProfileBean>) request.getAttribute("profiles");
    String q = (String) request.getAttribute("q");
    String msg = request.getParameter("msg");
    if (q == null) q = "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Profiles</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container wide">
        <h1>All Profiles</h1>

        <% if ("deleted".equals(msg)) { %>
            <div class="alert alert-ok">Profile deleted successfully.</div>
        <% } %>

        <form class="search-form" action="ProfileServlet" method="get">
            <input type="hidden" name="action" value="list">
            <input type="text" name="q" placeholder="Search by Student ID or Name"
                   value="<%= ProfileServlet.esc(q) %>">
            <button type="submit" class="btn-small">Search</button>
            <a class="btn-small btn-alt" href="ProfileServlet?action=list">Reset</a>
        </form>

        <div class="table-wrap">
        <table>
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Student ID</th>
                    <th>Programme</th>
                    <th>Email</th>
                    <th>Hobbies</th>
                    <th>Introduction</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
            <% if (profiles == null || profiles.isEmpty()) { %>
                <tr><td colspan="7" class="empty">No profiles found.</td></tr>
            <% } else {
                   for (ProfileBean p : profiles) { %>
                <tr>
                    <td><%= ProfileServlet.esc(p.getName()) %></td>
                    <td><%= ProfileServlet.esc(p.getStudentID()) %></td>
                    <td><%= ProfileServlet.esc(p.getProgramme()) %></td>
                    <td><%= ProfileServlet.esc(p.getEmail()) %></td>
                    <td><%= ProfileServlet.esc(p.getHobbies()) %></td>
                    <td><%= ProfileServlet.esc(p.getIntroduction()) %></td>
                    <td class="actions">
                        <a class="btn-small" href="ProfileServlet?action=edit&id=<%= java.net.URLEncoder.encode(p.getStudentID(), "UTF-8") %>">Edit</a>
                        <form action="ProfileServlet" method="post"
                              onsubmit="return confirm('Delete this profile?');">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="studentId" value="<%= ProfileServlet.esc(p.getStudentID()) %>">
                            <button type="submit" class="btn-small btn-danger">Delete</button>
                        </form>
                    </td>
                </tr>
            <%     }
               } %>
            </tbody>
        </table>
        </div>

        <a class="btn btn-alt" href="index.html">&larr; Add New Profile</a>
    </div>
</body>
</html>