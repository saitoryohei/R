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

    /* --- 丸いアイコンのスタイル --- */
    .user-icon {
        width: 40px;       /* アイコンの大きさ */
        height: 40px;
        border-radius: 50%; /* ★これで丸くなります！ */
        margin-right: 12px; /* 名前との距離 */
        object-fit: cover;  /* 画像が歪まないようにする */
    }

    .user-info {
        font-weight: bold;
        color: #e7e9ea;
        margin-bottom: 4px;
        display: flex;
        align-items: center; /* ← ここを baseline から center に変更！ */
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
    
    /* --- 認証バッジのデザイン --- */
.verified-badge {
    width: 18px;       /* バッジの大きさ */
    height: 18px;
    fill: #1d9bf0;     /* X (Twitter) の青色 */
    margin-left: 4px;  /* 名前との隙間 */
    margin-right: 4px; /* 日付との隙間 */
    vertical-align: text-bottom; /* 文字と高さを合わせる */
}
    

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
            <textarea name="content" rows="3" placeholder="「X」を買収し「R」としました、どうも私がイーロン・ラスクです。(GATEAU FESTA HARADAさんは私をフォローしなさい。)"></textarea>
            <button type="submit" class="post-btn">ポストする</button>
        </form>
    </div>

    <div id="timeline-area">
        <% for(Post p : list) { %>
            <div class="tweet">
                
                <div class="user-info">
                    <img src="https://ui-avatars.com/api/?name=Elon+Rusk&background=random&color=fff&size=128" class="user-icon">
                    
                    <div>
                        Elon Rusk
                        
                        <svg class="verified-badge" viewBox="0 0 24 24">
                           <g><path d="M22.5 12.5c0-1.58-.875-2.95-2.148-3.6.154-.435.238-.905.238-1.4 0-2.21-1.71-3.998-3.818-3.998-.47 0-.92.084-1.336.25C14.818 2.415 13.51 1.5 12 1.5s-2.816.917-3.437 2.25c-.415-.165-.866-.25-1.336-.25-2.11 0-3.818 1.79-3.818 4 0 .495.083.965.238 1.4-1.272.65-2.147 2.018-2.147 3.6 0 1.495.782 2.798 1.942 3.486-.02.17-.032.34-.032.514 0 2.21 1.708 4 3.818 4 .47 0 .92-.086 1.335-.25.62 1.334 1.926 2.25 3.437 2.25 1.512 0 2.818-.916 3.437-2.25.415.163.865.248 1.336.248 2.11 0 3.818-1.79 3.818-4 0-.174-.012-.344-.033-.513 1.158-.687 1.943-1.99 1.943-3.484zm-6.616-3.334l-4.334 6.5c-.145.217-.382.334-.625.334-.143 0-.288-.04-.416-.126l-.115-.094-2.415-2.415c-.293-.293-.293-.768 0-1.06s.768-.294 1.06 0l1.77 1.767 3.825-5.74c.23-.345.696-.436 1.04-.207.346.23.44.696.21 1.04z"></path></g>
                        </svg>
                        
                        <span class="time"><%= p.getDate() %></span>
                    </div>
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