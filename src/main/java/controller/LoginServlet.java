package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession; // ★重要！

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. フォームから送られた文字を受け取る
        String id = request.getParameter("userId");
        String pw = request.getParameter("pass");

        // 2. IDとパスワードがあっているか確認（現実はここでDB照合などをします）
        if ("admin".equals(id) && "1234".equals(pw)) {
            
            // ★ 合格！セッション（リストバンド）を発行する
            HttpSession session = request.getSession();
            session.setAttribute("loginUser", id); // "loginUser"という名札を貼る
            
            // タイムラインへご案内
            response.sendRedirect("TimelineServlet");
            
        } else {
            // 不合格。ログイン画面に戻す
            response.sendRedirect("login.jsp");
        }
    }
}