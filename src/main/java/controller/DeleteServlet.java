package controller;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/DeleteServlet")
public class DeleteServlet extends HttpServlet {
    
    // ★ 表示用ファイル（posts.csv）だけを操作対象にします
    private static final String FILE_PATH = "C:/mylog/posts.csv"; 

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // ▼ ログインチェック（検問）も入れておきましょう ▼
        HttpSession session = request.getSession();
        if (session.getAttribute("loginUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        // ▲ ここまで ▲

        String indexStr = request.getParameter("index");
        if (indexStr == null) {
            response.sendRedirect("TimelineServlet");
            return;
        }

        int deleteIndex = Integer.parseInt(indexStr);

        // ★ synchronized で「書き込み中はお手洗い」ロックをかける！
     // DeleteServlet.java の synchronized ブロックの中身

        synchronized (this) {
            
            // 1. 全行読み込む（ただし、有効な行だけ！）
            List<String> lines = new ArrayList<>();
            File csvFile = new File(FILE_PATH);
            
            if (csvFile.exists()) {
                try (BufferedReader br = new BufferedReader(
                        new InputStreamReader(new FileInputStream(csvFile), "UTF-8"))) {
                    String line;
                    while ((line = br.readLine()) != null) {
                        // ▼▼▼ ここが修正ポイント！ ▼▼▼
                        // 画面表示(TimelineServlet)と同じ条件でチェックする
                        // カンマが含まれていて、データが2つ以上ある行だけをリストに入れる
                        if (line.split(",", 2).length >= 2) {
                            lines.add(line);
                        }
                        // ▲▲▲ ゴミ行はここで捨てられる ▲▲▲
                    }
                }
            }

            // 2. 指定行を削除
            // （これで画面の行番号と、リストの行番号が完全に一致します）
            if (deleteIndex >= 0 && deleteIndex < lines.size()) {
                lines.remove(deleteIndex);
                
                // 3. 上書き保存
                try (PrintWriter pw = new PrintWriter(new BufferedWriter(
                        new OutputStreamWriter(new FileOutputStream(FILE_PATH, false), "UTF-8")))) {
                    for (String line : lines) {
                        pw.println(line);
                    }
                }
            } else {
                System.out.println("削除失敗：すでに誰かが消したか、行がズレています");
            }
        }
        
        
        // ロック解除

        // タイムラインに戻る
        response.sendRedirect("TimelineServlet");
    }
}