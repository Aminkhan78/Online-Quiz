package com.onlinequiz.servlets;

import com.onlinequiz.dao.QuestionDAO;
import com.onlinequiz.models.Question;
import com.onlinequiz.models.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "QuizServlet", urlPatterns = "/quiz")
public class QuizServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        QuestionDAO questionDAO = new QuestionDAO();
        try {
            List<Question> questions = questionDAO.getAllQuestions();
            System.out.println("DEBUG: Found " + questions.size() + " questions");
            if (questions.isEmpty()) {
                req.setAttribute("error", "No questions available. Please contact admin to add questions first.");
                req.getRequestDispatcher("/quiz.jsp").forward(req, resp);
                return;
            }
            req.setAttribute("questions", questions);
            req.getRequestDispatcher("/quiz.jsp").forward(req, resp);
        } catch (SQLException e) {
            System.err.println("DEBUG: SQL Error in QuizServlet: " + e.getMessage());
            req.setAttribute("error", "Database error: " + e.getMessage());
            req.getRequestDispatcher("/quiz.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        QuestionDAO questionDAO = new QuestionDAO();
        try {
            List<Question> questions = questionDAO.getAllQuestions();
            int score = 0;
            int total = questions.size();

            for (Question question : questions) {
                String userAnswer = req.getParameter("question_" + question.getId());
                if (question.getCorrectOption().equals(userAnswer)) {
                    score++;
                }
            }

            // Save result
            com.onlinequiz.dao.ResultDAO resultDAO = new com.onlinequiz.dao.ResultDAO();
            resultDAO.saveResult(user.getId(), score, total);

            req.setAttribute("score", score);
            req.setAttribute("total", total);
            req.setAttribute("percentage", (score * 100) / total);
            req.getRequestDispatcher("/result.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
