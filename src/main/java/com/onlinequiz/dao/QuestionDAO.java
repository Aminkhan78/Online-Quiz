package com.onlinequiz.dao;

import com.onlinequiz.models.Question;
import com.onlinequiz.utils.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class QuestionDAO {

    public List<Question> getAllQuestions() throws SQLException {
        String sql = "SELECT id, question_text, option_a, option_b, option_c, option_d, correct_option FROM questions ORDER BY id";
        List<Question> questions = new ArrayList<>();
        System.out.println("DEBUG: Executing query: " + sql);
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            System.out.println("DEBUG: Query executed, processing results...");
            while (rs.next()) {
                Question q = new Question();
                q.setId(rs.getLong("id"));
                q.setQuestionText(rs.getString("question_text"));
                q.setOptionA(rs.getString("option_a"));
                q.setOptionB(rs.getString("option_b"));
                q.setOptionC(rs.getString("option_c"));
                q.setOptionD(rs.getString("option_d"));
                q.setCorrectOption(rs.getString("correct_option"));
                questions.add(q);
                System.out.println("DEBUG: Added question: " + q.getQuestionText());
            }
            System.out.println("DEBUG: Total questions found: " + questions.size());
        }
        return questions;
    }

    public Question getQuestionById(long id) throws SQLException {
        String sql = "SELECT id, question_text, option_a, option_b, option_c, option_d, correct_option FROM questions WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Question q = new Question();
                    q.setId(rs.getLong("id"));
                    q.setQuestionText(rs.getString("question_text"));
                    q.setOptionA(rs.getString("option_a"));
                    q.setOptionB(rs.getString("option_b"));
                    q.setOptionC(rs.getString("option_c"));
                    q.setOptionD(rs.getString("option_d"));
                    q.setCorrectOption(rs.getString("correct_option"));
                    return q;
                }
                return null;
            }
        }
    }

    public boolean createQuestion(Question question) throws SQLException {
        String sql = "INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_option) VALUES (?, ?, ?, ?, ?, ?)";
        System.out.println("DEBUG: Creating question: " + question.getQuestionText());
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, question.getQuestionText());
            ps.setString(2, question.getOptionA());
            ps.setString(3, question.getOptionB());
            ps.setString(4, question.getOptionC());
            ps.setString(5, question.getOptionD());
            ps.setString(6, question.getCorrectOption());
            int result = ps.executeUpdate();
            System.out.println("DEBUG: Insert result: " + result);
            return result == 1;
        }
    }

    public boolean deleteQuestion(long id) throws SQLException {
        String sql = "DELETE FROM questions WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, id);
            return ps.executeUpdate() == 1;
        }
    }
}
