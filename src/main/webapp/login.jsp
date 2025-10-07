<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Online Quiz</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/ui/styles.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <c:if test="${param.registered == '1'}">
        <script>
            window.addEventListener('DOMContentLoaded', function(){
                // show a small toast later if needed
            });
        </script>
    </c:if>
  </head>
<body>
<div class="page">
  <div class="centered card form-card">
    <h2>Login</h2>
    <c:if test="${not empty error}"><div class="error">${error}</div></c:if>
    <c:if test="${param.registered == '1'}"><div class="note">Registration successful. Please login.</div></c:if>
    <form method="post" action="${pageContext.request.contextPath}/login">
        <input class="form-field" type="text" name="username" placeholder="Username" required />
        <input class="form-field" type="password" name="password" placeholder="Password" required />
        <button class="form-submit" type="submit">Login</button>
    </form>
    <p>Don't have an account? <a class="text-link" href="register.jsp">Register</a></p>
    <p><a class="text-link" href="index.jsp">Back</a></p>
  </div>
</div>
</body>
</html>




