<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String username = (String) session.getAttribute("username");
  String role = (String) session.getAttribute("role");
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>工作台</title>
  <style>
    * { margin:0; padding:0; box-sizing:border-box; }
    body { font-family:"Microsoft YaHei",sans-serif; min-height:100vh;
      background:#f0f2f5; color:#333; }
    .topbar { height:64px; background:linear-gradient(135deg,#667eea,#764ba2);
      color:#fff; display:flex; align-items:center; justify-content:space-between;
      padding:0 40px; }
    .topbar .logo { font-size:18px; font-weight:bold; }
    .topbar .user { font-size:14px; }
    .topbar .user a { color:#fff; text-decoration:none; margin-left:18px;
      padding:6px 14px; border:1px solid rgba(255,255,255,.7); border-radius:6px; }
    .topbar .user a:hover { background:rgba(255,255,255,.15); }
    .wrap { max-width:960px; margin:36px auto; padding:0 20px; }
    .hero { background:#fff; border-radius:12px; padding:28px 32px;
      margin-bottom:24px; display:flex; align-items:center; gap:18px;
      box-shadow:0 2px 12px rgba(0,0,0,.05); }
    .avatar { width:60px; height:60px; border-radius:50%;
      background:linear-gradient(135deg,#667eea,#764ba2); color:#fff;
      display:flex; align-items:center; justify-content:center;
      font-size:26px; font-weight:bold; }
    .hero h1 { font-size:22px; margin-bottom:6px; }
    .hero p { color:#999; font-size:14px; }
    .badge { display:inline-block; background:#e6f7ed; color:#52a86a;
      font-size:12px; padding:3px 12px; border-radius:12px; margin-top:6px; }
    .badge.admin { background:#fff1f0; color:#f5222d; }
    .grid { display:grid; grid-template-columns:repeat(3,1fr); gap:20px; }
    .tile { display:block; text-decoration:none; background:#fff; border-radius:12px;
      padding:26px 20px; text-align:center; color:#333;
      box-shadow:0 2px 12px rgba(0,0,0,.05); transition:transform .2s; }
    .tile:hover { transform:translateY(-4px); }
    .tile .ico { width:52px; height:52px; border-radius:12px; margin:0 auto 14px;
      display:flex; align-items:center; justify-content:center;
      font-size:24px; color:#fff; }
    .c1 { background:#667eea; } .c2 { background:#f59e42; }
    .c3 { background:#38b48b; } .c4 { background:#95a5a6; }
    .tile h3 { font-size:16px; margin-bottom:6px; }
    .tile p { font-size:13px; color:#aaa; }
    .moon { position:fixed; right:30px; bottom:30px; width:54px; height:54px;
      border-radius:50%; cursor:pointer; z-index:50; font-size:26px;
      background:radial-gradient(circle at 35% 35%,#fff8d0,#ffd700 60%,#e0a413);
      box-shadow:0 0 18px rgba(255,215,0,.55), inset -5px -5px 10px rgba(0,0,0,.12);
      display:flex; align-items:center; justify-content:center;
      transition:transform .3s, box-shadow .3s; }
    .moon:hover { transform:scale(1.12) rotate(-12deg);
      box-shadow:0 0 28px rgba(255,215,0,.9); }
  </style>
</head>
<body>
  <div class="moon" onclick="openEgg()" title="咦？">🌙</div>
  <script>
    function openEgg() {
      window.open('${pageContext.request.contextPath}/egg.jsp', 'egg',
        'width=480,height=640,left=300,top=80');
    }
  </script>
  <div class="topbar">
    <div class="logo">待办管理系统</div>
    <div class="user">
      你好，<%= username %>
      <a href="logout">退出登录</a>
    </div>
  </div>

  <div class="wrap">
    <div class="hero">
      <div class="avatar"><%= username.substring(0,1).toUpperCase() %></div>
      <div>
        <h1>欢迎回来，<%= username %></h1>
        <p>管理你的待办，高效每一天</p>
        <%
          if ("admin".equals(role)) {
        %>
        <span class="badge admin">管理员</span>
        <% } else { %>
        <span class="badge">普通用户</span>
        <% } %>
      </div>
    </div>

    <div class="grid">
      <a class="tile" href="todoList">
        <div class="ico c1">▤</div>
        <h3>我的待办</h3>
        <p>查看和管理自己的任务</p>
      </a>

      <%
        if ("admin".equals(role)) {
      %>
      <a class="tile" href="admin/todoList">
        <div class="ico c2">⚙</div>
        <h3>管理后台</h3>
        <p>查看所有用户的任务</p>
      </a>
      <% } %>

      <a class="tile" href="profile.jsp">
        <div class="ico c3">◉</div>
        <h3>个人资料</h3>
        <p>查看账号信息</p>
      </a>

      <a class="tile" href="logout">
        <div class="ico c4">↪</div>
        <h3>退出登录</h3>
        <p>结束当前会话</p>
      </a>
    </div>
  </div>
</body>
</html>
