<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.onlinequiz.models.User" %>
<%@ page import="com.onlinequiz.models.Question" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Panel - Online Quiz</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        body { font-family: Arial, sans-serif; margin: 2rem; }
        .card { max-width: 1000px; margin: 0 auto; padding: 1.5rem; border: 1px solid #ddd; border-radius: 8px; }
        .form-group { margin: 10px 0; }
        input, textarea, select { width: 100%; padding: 8px; margin: 4px 0; }
        button { padding: 8px 12px; margin: 4px; background: #0d6efd; color: #fff; border: none; border-radius: 4px; cursor: pointer; }
        .btn-danger { background: #dc3545; }
        .btn-success { background: #198754; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background: #f8f9fa; }
        .error { color: #c00; margin-bottom: 8px; }
        .success { color: #0a7; margin-bottom: 8px; }
        .hidden { display: none; }
    </style>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Inter:400,600">
</head>
<body>
<div class="card">
    <h2>Admin Panel - Question Management</h2>
    <p>Welcome, <%= user.getUsername() %></p>
    
    <% if (request.getAttribute("error") != null) { %>
        <div class="error"><%= request.getAttribute("error") %></div>
    <% } %>
    <% if (request.getAttribute("success") != null) { %>
        <div class="success"><%= request.getAttribute("success") %></div>
    <% } %>

    <h3>Add New Question</h3>
    <form method="post" action="${pageContext.request.contextPath}/admin">
        <input type="hidden" name="action" value="add">
        <div class="form-group">
            <textarea name="questionText" placeholder="Question text" required></textarea>
        </div>
        <div class="form-group">
            <input type="text" name="optionA" placeholder="Option A" required>
        </div>
        <div class="form-group">
            <input type="text" name="optionB" placeholder="Option B" required>
        </div>
        <div class="form-group">
            <input type="text" name="optionC" placeholder="Option C" required>
        </div>
        <div class="form-group">
            <input type="text" name="optionD" placeholder="Option D" required>
        </div>
        <div class="form-group">
            <select name="correctOption" required>
                <option value="">Select Correct Option</option>
                <option value="A">A</option>
                <option value="B">B</option>
                <option value="C">C</option>
                <option value="D">D</option>
            </select>
        </div>
        <button type="submit" class="btn-success">Add Question</button>
    </form>

    <h3>Existing Questions</h3>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Question</th>
                <th>Options</th>
                <th>Correct</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <% List<Question> questions = (List<Question>) request.getAttribute("questions"); %>
            <% if (questions != null && !questions.isEmpty()) { %>
                <% for (Question q : questions) { %>
                    <tr>
                        <td><%= q.getId() %></td>
                        <td><%= q.getQuestionText() %></td>
                        <td>
                            A) <%= q.getOptionA() %><br>
                            B) <%= q.getOptionB() %><br>
                            C) <%= q.getOptionC() %><br>
                            D) <%= q.getOptionD() %>
                        </td>
                        <td><%= q.getCorrectOption() %></td>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/admin" style="display: inline;">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="questionId" value="<%= q.getId() %>">
                                <button type="submit" class="btn-danger" onclick="return confirm('Delete this question?')">Delete</button>
                            </form>
                        </td>
                    </tr>
                <% } %>
            <% } else { %>
                <tr><td colspan="5">No questions found</td></tr>
            <% } %>
        </tbody>
    </table>

    <p><a href="dashboard.jsp">Back to Dashboard</a></p>
</div>
</body>
</html>

