<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Online Quiz</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/ui/styles.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  </head>
<body>
<div class="page">
  <div class="centered card">
    <h2>Online Quiz Application</h2>
    <p>Welcome! Login or register to take quizzes. Admins can add questions.</p>
    <div class="actions">
        <a class="button" href="login.jsp">Login</a>
        <a class="button success" href="register.jsp">Register</a>
    </div>
  </div>
</div>
</body>
</html>
