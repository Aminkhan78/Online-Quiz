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

@WebServlet(name = "AdminServlet", urlPatterns = "/admin")
public class AdminServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        QuestionDAO questionDAO = new QuestionDAO();
        try {
            req.setAttribute("questions", questionDAO.getAllQuestions());
            req.getRequestDispatcher("/admin.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String action = req.getParameter("action");
        QuestionDAO questionDAO = new QuestionDAO();

        try {
            if ("add".equals(action)) {
                Question question = new Question();
                question.setQuestionText(req.getParameter("questionText"));
                question.setOptionA(req.getParameter("optionA"));
                question.setOptionB(req.getParameter("optionB"));
                question.setOptionC(req.getParameter("optionC"));
                question.setOptionD(req.getParameter("optionD"));
                question.setCorrectOption(req.getParameter("correctOption"));

                if (questionDAO.createQuestion(question)) {
                    System.out.println("DEBUG: Question added successfully");
                    req.setAttribute("success", "Question added successfully!");
                } else {
                    System.out.println("DEBUG: Failed to add question");
                    req.setAttribute("error", "Failed to add question");
                }
            } else if ("delete".equals(action)) {
                long questionId = Long.parseLong(req.getParameter("questionId"));
                if (questionDAO.deleteQuestion(questionId)) {
                    req.setAttribute("success", "Question deleted successfully!");
                } else {
                    req.setAttribute("error", "Failed to delete question");
                }
            }

            req.setAttribute("questions", questionDAO.getAllQuestions());
            req.getRequestDispatcher("/admin.jsp").forward(req, resp);
        } catch (SQLException | NumberFormatException e) {
            req.setAttribute("error", "An error occurred: " + e.getMessage());
            try {
                req.setAttribute("questions", questionDAO.getAllQuestions());
            } catch (SQLException ex) {
                // ignore
            }
            req.getRequestDispatcher("/admin.jsp").forward(req, resp);
        }
    }
}
