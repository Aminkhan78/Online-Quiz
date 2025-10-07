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
    <title>Quiz Result - Online Quiz</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/ui/styles.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>
<div class="page">
  <div class="centered card" style="text-align:center">
    <h2>Quiz Completed!</h2>
    <p>Congratulations, <%= user.getUsername() %>!</p>
    
    <div class="score" style="color: var(--success); font-size: 44px; margin: 16px 0;">
        <%= request.getAttribute("score") %> / <%= request.getAttribute("total") %>
    </div>
    
    <div class="percentage" style="color: var(--muted)">
        <%= request.getAttribute("percentage") %>% Correct
    </div>
    
    <div class="details" style="margin: 20px 0; padding: 15px; background: var(--surface-2); border: 1px solid var(--border); border-radius: var(--radius-sm);">
        <p>You answered <strong><%= request.getAttribute("score") %></strong> out of <strong><%= request.getAttribute("total") %></strong> questions correctly.</p>
        <% 
            int percentage = (Integer) request.getAttribute("percentage");
            if (percentage >= 80) {
        %>
            <p style="color: var(--success); font-weight: bold;">Excellent work! 🎉</p>
        <% } else if (percentage >= 60) { %>
            <p style="color: var(--warning); font-weight: bold;">Good job! 👍</p>
        <% } else { %>
            <p style="color: var(--danger); font-weight: bold;">Keep practicing! 💪</p>
        <% } %>
    </div>
    
    <div class="actions" style="justify-content:center">
        <a class="button success" href="quiz">Take Quiz Again</a>
        <a class="button secondary" href="dashboard.jsp">Back to Dashboard</a>
    </div>
  </div>
</div>
</body>
</html>
