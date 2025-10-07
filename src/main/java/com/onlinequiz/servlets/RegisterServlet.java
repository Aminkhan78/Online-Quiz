package com.onlinequiz.servlets;

import com.onlinequiz.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet(name = "RegisterServlet", urlPatterns = "/register")
public class RegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String confirm = req.getParameter("confirm");

        if (username == null || username.isBlank() || password == null || password.length() < 6 || !password.equals(confirm)) {
            req.setAttribute("error", "Invalid input or passwords do not match (min 6 chars)");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        UserDAO userDAO = new UserDAO();
        try {
            boolean ok = userDAO.createUser(username, password);
            if (ok) {
                resp.sendRedirect(req.getContextPath() + "/login.jsp?registered=1");
            } else {
                req.setAttribute("error", "Registration failed");
                req.getRequestDispatcher("/register.jsp").forward(req, resp);
            }
        } catch (SQLException e) {
            if (e.getMessage() != null && e.getMessage().toLowerCase().contains("duplicate")) {
                req.setAttribute("error", "Username already exists");
                req.getRequestDispatcher("/register.jsp").forward(req, resp);
            } else {
                throw new ServletException(e);
            }
        }
    }
}




