<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register - Online Quiz</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/ui/styles.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>
<div class="page">
  <div class="centered card form-card">
    <h2>Register</h2>
    <c:if test="${not empty error}"><div class="error">${error}</div></c:if>
    <form method="post" action="${pageContext.request.contextPath}/register">
        <input class="form-field" type="text" name="username" placeholder="Username" required />
        <input class="form-field" type="password" name="password" placeholder="Password (min 6 chars)" required />
        <input class="form-field" type="password" name="confirm" placeholder="Confirm Password" required />
        <button class="form-submit" type="submit">Create Account</button>
    </form>
    <p>Already have an account? <a class="text-link" href="login.jsp">Login</a></p>
    <p><a class="text-link" href="index.jsp">Back</a></p>
  </div>
</div>
</body>
</html>




