package com.onlinequiz.dao;

import com.onlinequiz.models.Result;
import com.onlinequiz.utils.DBUtil;

import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class ResultDAO {

    public boolean saveResult(long userId, int score, int total) throws SQLException {
        String sql = "INSERT INTO results (user_id, score, total, taken_at) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, userId);
            ps.setInt(2, score);
            ps.setInt(3, total);
            ps.setTimestamp(4, Timestamp.valueOf(LocalDateTime.now()));
            return ps.executeUpdate() == 1;
        }
    }

    public List<Result> getResultsByUserId(long userId) throws SQLException {
        String sql = "SELECT id, user_id, score, total, taken_at FROM results WHERE user_id = ? ORDER BY taken_at DESC";
        List<Result> results = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Result r = new Result();
                    r.setId(rs.getLong("id"));
                    r.setUserId(rs.getLong("user_id"));
                    r.setScore(rs.getInt("score"));
                    r.setTotal(rs.getInt("total"));
                    r.setTakenAt(rs.getTimestamp("taken_at").toLocalDateTime());
                    results.add(r);
                }
            }
        }
        return results;
    }

    public List<Result> getAllResults() throws SQLException {
        String sql = "SELECT r.id, r.user_id, r.score, r.total, r.taken_at, u.username " +
                    "FROM results r JOIN users u ON r.user_id = u.id ORDER BY r.taken_at DESC";
        List<Result> results = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Result r = new Result();
                r.setId(rs.getLong("id"));
                r.setUserId(rs.getLong("user_id"));
                r.setScore(rs.getInt("score"));
                r.setTotal(rs.getInt("total"));
                r.setTakenAt(rs.getTimestamp("taken_at").toLocalDateTime());
                results.add(r);
            }
        }
        return results;
    }
}

