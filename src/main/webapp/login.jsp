<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ログイン</title>
</head>
<body>
    <div style="text-align:center; margin-top:50px;">
        <h2>管理者ログイン</h2>
        <form action="LoginServlet" method="post">
            ID: <input type="text" name="userId"><br><br>
            PASS: <input type="password" name="pass"><br><br>
            <button type="submit">ログイン</button>
        </form>
    </div>
</body>
</html>