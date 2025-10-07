<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.onlinequiz.models.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - Online Quiz</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/ui/styles.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>
<div class="page">
  <div class="centered card">
    <h2>Welcome, <%= user.getUsername() %></h2>
    <p>Role: <%= user.getRole() %></p>
    <div class="actions">
        <a class="button secondary" href="logout">Logout</a>
        <% if ("ADMIN".equalsIgnoreCase(user.getRole())) { %>
            <a class="button" href="admin">Admin Panel</a>
        <% } %>
        <a class="button success" href="quiz">Take Quiz</a>
    </div>
  </div>
</div>
</body>
</html>



