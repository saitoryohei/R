package model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class PostDAO {
    // 接続設定
    private final String JDBC_URL = "jdbc:mysql://localhost:3306/r_sns?characterEncoding=UTF-8&serverTimezone=Asia/Tokyo";
    private final String DB_USER = "root";
    private final String DB_PASS = "1234"; // Macや設定によっては "root" かも

    // データベース接続
    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS);
    }

    // 全件取得（Read）
    public List<Post> findAll() {
        List<Post> list = new ArrayList<>();
        // SQLで「新しい順（DESC）」に並べ替えて取得する
        String sql = "SELECT * FROM posts ORDER BY id DESC";

        try (Connection conn = getConnection();
             PreparedStatement pStmt = conn.prepareStatement(sql);
             ResultSet rs = pStmt.executeQuery()) {

            while (rs.next()) {
                int id = rs.getInt("id");
                String content = rs.getString("content");
                // 日付を少し綺麗に整形して取得
                String date = rs.getTimestamp("created_at").toString().substring(0, 16);
                list.add(new Post(id, content, date));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // 新規投稿（Create）
    public void create(String content) {
        String sql = "INSERT INTO posts (content) VALUES (?)";
        try (Connection conn = getConnection();
             PreparedStatement pStmt = conn.prepareStatement(sql)) {
            pStmt.setString(1, content);
            pStmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // 削除（Delete）
    public void delete(int id) {
        String sql = "DELETE FROM posts WHERE id = ?";
        try (Connection conn = getConnection();
             PreparedStatement pStmt = conn.prepareStatement(sql)) {
            pStmt.setInt(1, id);
            pStmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}