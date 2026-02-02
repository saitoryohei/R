<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.Post" %>
<%
    List<Post> list = (List<Post>) request.getAttribute("list");
    if (list == null) list = new ArrayList<>();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>R - Home</title>
<style>
    /* --- 全体のリセット --- */
    body {
        background-color: #000000;
        color: #e7e9ea;
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
        margin: 0;
        display: flex;
        justify-content: center;
    }

    /* --- メインレイアウト --- */
    .container {
        width: 100%;
        max-width: 600px;
        border-left: 1px solid #2f3336;
        border-right: 1px solid #2f3336;
        min-height: 100vh;
    }

    /* --- ヘッダー（ログアウトボタン修正） --- */
    .header {
        position: sticky;
        top: 0;
        background-color: rgba(0, 0, 0, 0.65);
        backdrop-filter: blur(12px);
        border-bottom: 1px solid #2f3336;
        padding: 10px 16px;
        z-index: 100;
        display: flex;
        align-items: center;
        justify-content: space-between; /* 左右に配置 */
    }
    
    .logo-img { width: 80px; height: auto; }

    /* ▼▼▼ 修正1：ログアウトをボタン化 ▼▼▼ */
    .logout-btn {
        color: #eff3f4;
        text-decoration: none;
        font-size: 14px;
        font-weight: bold;
        border: 1px solid #536471; /* グレーの枠線 */
        padding: 6px 16px;
        border-radius: 9999px;     /* 丸いボタン */
        transition: background-color 0.2s;
    }
    .logout-btn:hover {
        background-color: rgba(239, 243, 244, 0.1); /* ホバー時にうっすら白く */
    }

    /* --- 投稿フォーム --- */
    .post-box {
        padding: 16px;
        border-bottom: 1px solid #2f3336;
    }
    .post-box::after { content: ""; display: block; clear: both; } /* clearfix */

    textarea {
        width: 100%;
        background-color: transparent;
        border: none;
        color: white;
        font-size: 20px;
        resize: none;
        outline: none;
        font-family: inherit;
        margin-bottom: 10px;
    }

    .post-btn {
        background-color: #1d9bf0;
        color: white;
        border: none;
        padding: 8px 16px;
        border-radius: 9999px;
        font-weight: bold;
        cursor: pointer;
        float: right;
        transition: background-color 0.2s;
    }
    .post-btn:hover { background-color: #1a8cd8; }

    /* --- タイムライン（日時と本文の修正） --- */
    .tweet {
        padding: 16px;
        border-bottom: 1px solid #2f3336;
        transition: background-color 0.2s;
    }
    .tweet:hover { background-color: #080808; }

    .user-info {
        font-weight: bold;
        color: #e7e9ea;
        margin-bottom: 4px;
        display: flex; /* 横並びにする */
        align-items: baseline;
    }
    
    .time {
        color: #71767b; /* グレー文字 */
        font-weight: normal;
        margin-left: 8px; /* 名前との間隔 */
        font-size: 14px;
    }

    .content {
        color: #e7e9ea;
        line-height: 1.5;
        font-size: 15px;
        white-space: pre-wrap;
        word-wrap: break-word;
        margin-top: 2px;
    }

    .actions {
        margin-top: 10px;
        text-align: right;
    }
    
    .delete-btn {
        background: none;
        border: none;
        color: #71767b;
        font-size: 12px;
        cursor: pointer;
        transition: color 0.2s;
    }
    .delete-btn:hover { color: #f4212e; }

</style>
</head>
<body>

<div class="container">
    <div class="header">
        <img src="images/r.png" alt="R" class="logo-img">
        <a href="LogoutServlet" class="logout-btn">ログアウト</a>
    </div>

    <div class="post-box">
        <form action="PostServlet" method="post">
            <textarea name="content" rows="3" placeholder="いまどうしてる？"></textarea>
            <button type="submit" class="post-btn">ポストする</button>
        </form>
    </div>

    <div id="timeline-area">
        <% for(Post p : list) { %>
            <div class="tweet">
                <div class="user-info">
                    Anonymous User <span class="time"><%= p.getDate() %></span>
                </div>
                
                <div class="content"><%= p.getContent() %></div>
                
                <div class="actions">
                    <form action="DeleteServlet" method="get" style="display:inline;">
                        <input type="hidden" name="id" value="<%= p.getId() %>">
                        <button type="submit" class="delete-btn">削除</button>
                    </form>
                </div>
            </div>
        <% } %>
    </div>
</div>

<script>
    // 入力中は更新しないスクリプト
    setInterval(function() {
        var activeElement = document.activeElement;
        var isTyping = (activeElement.tagName === "TEXTAREA" || activeElement.tagName === "INPUT");
        if (!isTyping) {
            window.location.href = "TimelineServlet";
        }
    }, 10000);
</script>

</body>
</html>