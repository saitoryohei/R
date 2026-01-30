<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.Post" %>
<%
    // データ受け取り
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
        background-color: #000000; /* 真っ黒な背景 */
        color: #e7e9ea;            /* オフホワイトの文字 */
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
        margin: 0;
        display: flex;
        justify-content: center;   /* 中央寄せ */
    }

    /* --- メインのカラム（スマホっぽい縦長エリア） --- */
    .container {
        width: 100%;
        max-width: 600px; /* PCで見ても幅広になりすぎないように */
        border-left: 1px solid #2f3336;  /* 暗いグレーの境界線 */
        border-right: 1px solid #2f3336;
        min-height: 100vh;
    }

    /* --- ヘッダー（ロゴがある場所） --- */
    .header {
        position: sticky;
        top: 0;
        background-color: rgba(0, 0, 0, 0.65); /* 半透明の黒 */
        backdrop-filter: blur(12px);           /* すりガラス効果 */
        border-bottom: 1px solid #2f3336;
        padding: 10px 16px;
        z-index: 100;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }
    
    .logo-img {
        width: 90px; /* ロゴのサイズ調整 */
        height: auto;
    }

    .logout-link {
        color: #71767b;
        text-decoration: none;
        font-size: 14px;
    }
    .logout-link:hover { color: #1d9bf0; }

    /* --- 投稿エリア --- */
    .post-box {
        padding: 16px;
        border-bottom: 1px solid #2f3336;
    }
    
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
        background-color: #1d9bf0; /* あの「水色」 */
        color: white;
        border: none;
        padding: 8px 16px;
        border-radius: 9999px;     /* 丸っこいボタン */
        font-weight: bold;
        cursor: pointer;
        float: right;              /* 右寄せ */
    }
    .post-btn:hover { background-color: #1a8cd8; }

    /* --- タイムライン（投稿一覧） --- */
    .tweet {
        padding: 16px;
        border-bottom: 1px solid #2f3336;
        transition: background-color 0.2s;
    }
    .tweet:hover {
        background-color: #080808; /* ホバー時にうっすら明るく */
    }

    .user-info {
        font-weight: bold;
        margin-bottom: 4px;
    }
    .time {
        color: #71767b;
        font-weight: normal;
        margin-left: 5px;
        font-size: 14px;
    }

    .content {
        line-height: 1.5;
        font-size: 15px;
        white-space: pre-wrap; /* 改行をそのまま表示 */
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
    }
    .delete-btn:hover { color: #f4212e; /* 削除ボタンは赤く */ }
    
    /* クリアフィックス（float解除用） */
    .clearfix::after {
        content: "";
        display: block;
        clear: both;
    }
</style>
</head>
<body>

<div class="container">
    <div class="header">
        <img src="images/r.png" alt="R Logo" class="logo-img">
        <a href="LogoutServlet" class="logout-link">ログアウト</a>
    </div>

    <div class="post-box clearfix">
        <form action="PostServlet" method="post">
            <textarea name="content" rows="3" placeholder="Rが講義中にのみ開かれるサーバー、それが「R」！"></textarea>
            <button type="submit" class="post-btn">ポストする</button>
        </form>
    </div>

    <div id="timeline-area">
        <% 
     // 最後（新しい）からスタートして、0番まで戻る
        for(int i = list.size() - 1; i >= 0; i--) {
            Post p = list.get(i);
            // 投稿データを逆順（新しい順）に表示したい場合はここを工夫
        %>
            <div class="tweet">
                <div class="user-info">
                    Anonymous User <span class="time"><%= p.getDate() %></span>
                </div>
                <div class="content"><%= p.getContent() %></div>
                
                <div class="actions">
                    <form action="DeleteServlet" method="get" style="display:inline;">
                        <input type="hidden" name="index" value="<%= i %>">
                        <button type="submit" class="delete-btn">削除</button>
                    </form>
                </div>
            </div>
        <% } %>
    </div>
</div>

<script>
    // ページが開いてから自動更新チェックを開始
    setInterval(function() {
        
        // いま、カーソルがどこにあるか調べる
        var activeElement = document.activeElement;
        
        // 「テキストエリア」か「入力欄」にカーソルがあるか？
        var isTyping = (activeElement.tagName === "TEXTAREA" || activeElement.tagName === "INPUT");

        if (isTyping) {
            // 入力中なら、何もしない（更新をスキップ！）
            console.log("入力中なので更新を我慢しました");
        } else {
            // 入力していない時だけ、更新する
            window.location.href = "TimelineServlet";
        }

    }, 10000); // ★ここの数字はお好みで（10000 = 10秒）
</script>

</body>
</html>