package controller;

import java.io.BufferedWriter;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/PostServlet")
public class PostServlet extends HttpServlet {
    
    // 1. ファイルを2つ定義します
    private static final String ACTIVE_FILE  = "C:/mylog/posts.csv";   // 表示用（消えるやつ）
    private static final String HISTORY_FILE = "C:/mylog/history.csv"; // 保存用（消えないやつ）

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String content = request.getParameter("content");
        
        // 日付の取得
        String date = new java.text.SimpleDateFormat("yyyy/MM/dd HH:mm").format(new java.util.Date());
        
        // カンマ対策
        content = content.replace(",", "、"); 
        String line = date + "," + content;

     // ▼▼▼▼▼ ここから「鍵」をかけます！ ▼▼▼▼▼
        synchronized (this) {

            // 作業A：表示用ファイルへの書き込み
            try (PrintWriter pw = new PrintWriter(new BufferedWriter(
                    new OutputStreamWriter(new FileOutputStream(ACTIVE_FILE, true), "UTF-8")))) {
                pw.println(line);
            } catch (IOException e) {
                e.printStackTrace();
            }

            // 作業B：保存用ファイルへの書き込み
            try (PrintWriter pw = new PrintWriter(new BufferedWriter(
                    new OutputStreamWriter(new FileOutputStream(HISTORY_FILE, true), "UTF-8")))) {
                pw.println(line);
            } catch (IOException e) {
                e.printStackTrace();
            }

        } 
        // ▲▲▲▲▲ ここで「鍵」を開けます！ ▲▲▲▲▲

        // 終わったらタイムラインへ移動
        response.sendRedirect("TimelineServlet");
    
    
    
    
    }}

        
