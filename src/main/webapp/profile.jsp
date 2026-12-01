<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>个人资料</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body {
      font-family: "Microsoft YaHei", sans-serif;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      background: linear-gradient(135deg, #667eea, #764ba2);
    }
    .card {
      width: 360px;
      background: #fff;
      padding: 40px 32px;
      border-radius: 12px;
      box-shadow: 0 12px 40px rgba(0,0,0,0.15);
      text-align: center;
    }
    .avatar {
      width: 72px;
      height: 72px;
      margin: 0 auto 20px;
      border-radius: 50%;
      background: #667eea;
      color: #fff;
      font-size: 32px;
      line-height: 72px;
    }
    .card h1 { font-size: 22px; color: #333; margin-bottom: 20px; }
    .info {
      text-align: left;
      color: #555;
      font-size: 15px;
      line-height: 2.2;
      margin-bottom: 28px;
    }
    .info b { color: #667eea; }
    .back {
      display: inline-block;
      padding: 12px 32px;
      background: #667eea;
      color: #fff;
      text-decoration: none;
      border-radius: 6px;
      font-size: 15px;
    }
    .back:hover { background: #764ba2; }
  </style>
</head>
<body>
  <div class="card">
    <div class="avatar"><%= username.charAt(0) %></div>
    <h1>个人资料</h1>
    <div class="info">
      用户名：<b><%= username %></b><br>
      登录状态：<b>已登录</b>
    </div>
    <a class="back" href="welcome.jsp">返回欢迎页</a>
  </div>
</body>
</html>
