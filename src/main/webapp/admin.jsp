<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>管理コンソール</title>
<style>
    body { font-family: sans-serif; padding: 20px; }
    .box { border: 1px solid #ccc; padding: 20px; margin-bottom: 20px; border-radius: 8px; }
    textarea { width: 100%; height: 80px; }
    button { padding: 10px 20px; cursor: pointer; }
    .btn-blue { background: #1da1f2; color: white; border: none; }
    .btn-green { background: #17bf63; color: white; border: none; }
</style>
</head>
<body>
    <h1>自分専用CMS</h1>

    <div class="box">
        <h3>📝 新規投稿</h3>
        <form action="PostServlet" method="post">
            <textarea name="content" placeholder="今どうしてる？" required></textarea><br><br>
            <button type="submit" class="btn-blue">投稿して保存</button>
        </form>
    </div>

    <div class="box">
        <h3>⚙️ サイト生成</h3>
        <p>溜まったログをHTMLファイルとして書き出します。</p>
        <form action="ExportServlet" method="post">
            <button type="submit" class="btn-green">HTML書き出し実行</button>
        </form>
    </div>
</body>
</html>