package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.PostDAO;

@WebServlet("/DeleteServlet")
public class DeleteServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // ログインチェック
        HttpSession session = request.getSession();
        if (session.getAttribute("loginUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String idStr = request.getParameter("id"); // "index" ではなく "id" を受け取る
        
        if (idStr != null) {
            int id = Integer.parseInt(idStr);
            PostDAO dao = new PostDAO();
            dao.delete(id);
        }
        response.sendRedirect("TimelineServlet");
    }
}