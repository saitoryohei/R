package controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.Post;
import model.PostDAO;

@WebServlet("/TimelineServlet")
public class TimelineServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // ログインチェック
        HttpSession session = request.getSession();
        if (session.getAttribute("loginUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // DAOを使ってデータベースから取得
        PostDAO dao = new PostDAO();
        List<Post> postList = dao.findAll();

        // JSPに渡す
        request.setAttribute("list", postList);
        request.getRequestDispatcher("/timeline.jsp").forward(request, response);
    }
}