package controller;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.Post; // Postクラスを使います

@WebServlet("/TimelineServlet")
public class TimelineServlet extends HttpServlet {
    
    // ★ファイルの場所（前回と同じにしてください）
    private static final String FILE_PATH = "C:/mylog/posts.csv"; 

 // TimelineServlet.java の doGetメソッド修正版

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // ▼ ログインチェック
        HttpSession session = request.getSession();
        if (session.getAttribute("loginUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Post> postList = new ArrayList<>();
        File csvFile = new File("C:/mylog/posts.csv");

        if (csvFile.exists()) {
            try (BufferedReader br = new BufferedReader(
                    new InputStreamReader(new FileInputStream(csvFile), "UTF-8"))) {
                String line;
                while ((line = br.readLine()) != null) {
                    // ▼▼▼ ここが重要！DeleteServletと同じ条件にする ▼▼▼
                    String[] data = line.split(",", 2);
                    
                    // 「カンマがちゃんとあって、中身が2つ以上ある行」だけを読み込む
                    if (data.length >= 2 && data[0].length() > 0) {
                         postList.add(new Post(data[0], data[1]));
                    }
                    // ▲▲▲ ゴミデータ（空行など）はここで無視される ▲▲▲
                }
            }
        }

        request.setAttribute("list", postList);
        request.getRequestDispatcher("/timeline.jsp").forward(request, response);
    }
}