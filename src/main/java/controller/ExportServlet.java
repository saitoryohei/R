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
import java.util.Collections;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ExportServlet")
public class ExportServlet extends HttpServlet {
    
    // ★重要：ファイルの場所
    private static final String CSV_PATH = "C:/mylog/posts.csv";
    private static final String OUTPUT_HTML = "C:/mylog/index.html"; 

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. CSVファイルを読み込む
        List<String> lines = new ArrayList<>();
        File csvFile = new File(CSV_PATH);
        
        if (csvFile.exists()) {
            try (BufferedReader br = new BufferedReader(
                    new InputStreamReader(new FileInputStream(csvFile), "UTF-8"))) {
                String line;
                while ((line = br.readLine()) != null) {
                    lines.add(line);
                }
            }
        }

        // 最新の投稿を上にするため、リストを逆順にする
        Collections.reverse(lines);

        // 2. HTMLファイルを作成して書き込む
        try (PrintWriter pw = new PrintWriter(
                new BufferedWriter(new OutputStreamWriter(new FileOutputStream(OUTPUT_HTML), "UTF-8")))) {
            
            // --- HTMLのヘッダー（CSSデザイン） ---
            pw.println("<!DOCTYPE html>");
            pw.println("<html lang='ja'><head><meta charset='UTF-8'>");
            pw.println("<meta name='viewport' content='width=device-width, initial-scale=1.0'>");
            pw.println("<title>My Log</title>");
            // X(Twitter)風の簡易スタイル
            pw.println("<style>");
            pw.println("body { font-family: sans-serif; background-color: #f5f8fa; margin: 0; padding: 20px; }");
            pw.println(".container { max-width: 600px; margin: 0 auto; }");
            pw.println("h1 { color: #1da1f2; text-align: center; }");
            pw.println(".card { background: white; border: 1px solid #e1e8ed; border-radius: 10px; padding: 15px; margin-bottom: 15px; }");
            pw.println(".date { color: #657786; font-size: 0.8em; margin-bottom: 5px; }");
            pw.println(".text { font-size: 1.1em; line-height: 1.5; white-space: pre-wrap; }"); // 改行を反映
            pw.println("</style>");
            pw.println("</head><body>");
            
            pw.println("<div class='container'>");
            pw.println("<h1>My Updates</h1>");

            // --- CSVの中身をループしてHTMLにする ---
            for (String line : lines) {
                String[] data = line.split(",", 2); // 最大2分割
                if(data.length >= 2) {
                    String date = data[0];
                    String content = data[1];
                    
                    pw.println("<div class='card'>");
                    pw.println("<div class='date'>" + date + "</div>");
                    pw.println("<div class='text'>" + content + "</div>");
                    pw.println("</div>");
                }
            }
            
            pw.println("</div>"); // container close
            pw.println("</body></html>");
        }

        System.out.println("HTML書き出し完了: " + OUTPUT_HTML);
        
        // 管理画面に戻る
        response.sendRedirect("admin.jsp");
    }
}