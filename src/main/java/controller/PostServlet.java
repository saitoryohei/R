package controller;

import java.io.BufferedWriter;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.Date;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/PostServlet")
public class PostServlet extends HttpServlet {
    
    // ★重要：保存先のパス（Windows以外はここを書き換える）
    private static final String FILE_PATH = "C:/mylog/posts.csv"; 

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String content = request.getParameter("content");
        
        // 現在時刻を取得
        String date = new SimpleDateFormat("yyyy/MM/dd HH:mm").format(new Date());

        // CSVファイルに書き込む処理
        // FileOutputStream(パス, true) ← trueにすると「上書き」ではなく「追記」になる
        try (PrintWriter pw = new PrintWriter(new BufferedWriter(
                new OutputStreamWriter(new FileOutputStream(FILE_PATH, true), "UTF-8")))) {
            
            // CSV形式（日付,内容）で1行書き込む
            // 内容に含まれるカンマは、バグの元になるので読点「、」に置換しておく配慮
            content = content.replace(",", "、");
            pw.println(date + "," + content);
        }

        System.out.println("投稿を保存しました: " + content);

        // 管理画面に戻る
        response.sendRedirect("admin.jsp"); 
    }
}