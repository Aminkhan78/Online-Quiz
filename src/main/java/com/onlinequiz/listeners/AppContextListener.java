package com.onlinequiz.listeners;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

@WebListener
public class AppContextListener implements ServletContextListener {

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/onlinequiz?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String JDBC_USER = "root";
    private static final String JDBC_PASS = "aminkhan";

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS)) {
                try (Statement st = conn.createStatement()) {
                    st.execute("CREATE TABLE IF NOT EXISTS users (" +
                            "id BIGINT PRIMARY KEY AUTO_INCREMENT, " +
                            "username VARCHAR(100) UNIQUE NOT NULL, " +
                            "password_hash VARCHAR(200) NOT NULL, " +
                            "role VARCHAR(20) NOT NULL" +
                            ")");

                    st.execute("CREATE TABLE IF NOT EXISTS questions (" +
                            "id BIGINT PRIMARY KEY AUTO_INCREMENT, " +
                            "question_text VARCHAR(1000) NOT NULL, " +
                            "option_a VARCHAR(255) NOT NULL, " +
                            "option_b VARCHAR(255) NOT NULL, " +
                            "option_c VARCHAR(255) NOT NULL, " +
                            "option_d VARCHAR(255) NOT NULL, " +
                            "correct_option CHAR(1) NOT NULL" +
                            ")");

                    st.execute("CREATE TABLE IF NOT EXISTS results (" +
                            "id BIGINT PRIMARY KEY AUTO_INCREMENT, " +
                            "user_id BIGINT NOT NULL, " +
                            "score INT NOT NULL, " +
                            "total INT NOT NULL, " +
                            "taken_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, " +
                            "FOREIGN KEY (user_id) REFERENCES users(id)" +
                            ")");

                    // Seed admin user if not exists (username: admin, password: admin123)
                    st.execute("INSERT INTO users (username, password_hash, role) " +
                            "SELECT * FROM (SELECT 'admin' AS username, '" +
                            org.mindrot.jbcrypt.BCrypt.hashpw("admin123", org.mindrot.jbcrypt.BCrypt.gensalt()) +
                            "' AS password_hash, 'ADMIN' AS role) AS tmp " +
                            "WHERE NOT EXISTS (SELECT 1 FROM users WHERE username='admin') LIMIT 1");
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            throw new RuntimeException("Failed to initialize database", e);
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // nothing to cleanup for embedded H2 with AUTO_SERVER
    }
}



