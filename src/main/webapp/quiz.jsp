<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.onlinequiz.models.User" %>
<%@ page import="com.onlinequiz.models.Question" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    List<Question> questions = (List<Question>) request.getAttribute("questions");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Online Quiz</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/ui/styles.css">
</head>
<body>
    <header class="site-header" role="banner">
        <div class="container header-inner">
            <div class="brand" aria-label="Online Quiz">
                <img src="<%=request.getContextPath()%>/ui/logo.svg" alt="Online Quiz Logo" width="28" height="28" />
                <span class="brand-name">Online Quiz</span>
            </div>
            <button id="themeToggle" class="icon-btn" type="button" aria-pressed="false" aria-label="Toggle theme">
                <span class="icon-sun" aria-hidden="true"></span>
                <span class="icon-moon" aria-hidden="true"></span>
            </button>
        </div>
    </header>

    <main class="site-main" role="main">
        <section class="hero" aria-label="Introduction">
            <div class="container">
                <h1 class="hero-title">Welcome, <%= user.getUsername() %></h1>
                <p class="hero-subtitle">Answer the questions and see your results instantly.</p>
            </div>
        </section>

        <section class="quiz-section" aria-label="Quiz">
            <div class="container">
                <div id="quizCard" class="quiz-card" role="region" aria-live="polite" aria-atomic="true">
                    <div class="quiz-progress" aria-label="Quiz progress">
                        <div id="progressBar" class="progress-bar" style="--progress: 0%"></div>
                    </div>

                    <div class="quiz-header">
                        <div id="questionMeta" class="question-meta" aria-live="polite"></div>
                        <div class="spacer"></div>
                        <a class="ghost-btn" href="<%=request.getContextPath()%>/dashboard.jsp">Back</a>
                    </div>

                    <h2 id="questionText" class="question-text"></h2>

                    <form id="optionsForm" class="options-grid" role="group" aria-labelledby="questionText">
                        <!-- Options rendered by JS -->
                    </form>

                    <div class="quiz-controls">
                        <button id="prevBtn" class="secondary-btn" type="button" aria-label="Previous question">Prev (P)</button>
                        <button id="skipBtn" class="ghost-btn" type="button" aria-label="Skip question">Skip</button>
                        <button id="nextBtn" class="primary-btn" type="button" aria-label="Next question">Next (N)</button>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <div id="resultModal" class="modal" role="dialog" aria-modal="true" aria-hidden="true" aria-labelledby="resultTitle">
        <div class="modal-backdrop" data-close></div>
        <div class="modal-content" role="document">
            <button class="icon-btn modal-close" type="button" aria-label="Close" data-close>×</button>
            <h3 id="resultTitle">Your Result</h3>
            <p id="resultSummary" class="result-summary"></p>
            <div id="answerReview" class="answer-review" aria-label="Answer review"></div>
            <div class="modal-actions">
                <button id="retryBtn" class="primary-btn" type="button">Retry</button>
                <button id="finishBtn" class="secondary-btn" type="button" data-close>Close</button>
            </div>
        </div>
    </div>

    <script>
      // Provide server-side questions to the UI script when available
      (function() {
        var qs = [];
        <% if (questions != null) { 
             for (int i = 0; i < questions.size(); i++) { 
                 com.onlinequiz.models.Question q = questions.get(i); %>
          qs.push({
            id: <%= q.getId() %>,
            text: "<%= org.apache.commons.text.StringEscapeUtils.escapeEcmaScript(q.getQuestionText()) %>",
            options: [
              "<%= org.apache.commons.text.StringEscapeUtils.escapeEcmaScript(q.getOptionA()) %>",
              "<%= org.apache.commons.text.StringEscapeUtils.escapeEcmaScript(q.getOptionB()) %>",
              "<%= org.apache.commons.text.StringEscapeUtils.escapeEcmaScript(q.getOptionC()) %>",
              "<%= org.apache.commons.text.StringEscapeUtils.escapeEcmaScript(q.getOptionD()) %>"
            ],
            correct: (function(){
              var m = { 'A':0, 'B':1, 'C':2, 'D':3 };
              return m['<%= q.getCorrectOption() %>'] != null ? m['<%= q.getCorrectOption() %>'] : -1;
            })()
          });
        <%   } 
           } %>
        window.serverQuestions = qs;
        window.serverPostUrl = '<%=request.getContextPath()%>/quiz';
      })();
    </script>
    <script src="<%=request.getContextPath()%>/ui/app.js"></script>
</body>
</html>