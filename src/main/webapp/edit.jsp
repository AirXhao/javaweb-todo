<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%
  String username = (String) session.getAttribute("username");
  Map<String,Object> todo = (Map<String,Object>) request.getAttribute("todo");
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>编辑任务</title>
  <style>
    * { margin:0; padding:0; box-sizing:border-box; }
    body { font-family:"Microsoft YaHei",sans-serif; min-height:100vh; background:#f0f2f5; color:#333; }
    .topbar { height:64px; background:linear-gradient(135deg,#667eea,#764ba2); color:#fff;
      display:flex; align-items:center; justify-content:space-between; padding:0 40px; }
    .topbar .logo { font-size:18px; font-weight:bold; }
    .wrap { max-width:640px; margin:48px auto; padding:0 20px; }
    .card { background:#fff; border-radius:12px; padding:32px;
      box-shadow:0 2px 12px rgba(0,0,0,.05); }
    .card h1 { font-size:22px; margin-bottom:6px; }
    .card .sub { color:#999; font-size:14px; margin-bottom:24px; }
    .card label { display:block; margin-bottom:8px; color:#555; font-size:14px; }
    .card input[type=text] { width:100%; padding:12px 14px; border:1px solid #ddd;
      border-radius:8px; font-size:14px; margin-bottom:24px; }
    .card input[type=text]:focus { outline:none; border-color:#667eea; }
    .btns { display:flex; gap:12px; }
    .btns button, .btns a { flex:1; text-align:center; padding:12px; border-radius:8px;
      font-size:14px; text-decoration:none; cursor:pointer; }
    .save { background:#667eea; color:#fff; border:none; }
    .cancel { background:#f0f0f0; color:#666; line-height:20px; }
  </style>
</head>
<body>
  <div class="topbar"><div class="logo">待办管理系统</div></div>
  <div class="wrap">
    <div class="card">
      <h1>编辑任务</h1>
      <p class="sub">修改完成后点保存</p>
      <form action="${pageContext.request.contextPath}/editTodo" method="post">
        <input type="hidden" name="id" value="<%= todo.get("id") %>">
        <label>任务内容</label>
        <input type="text" name="title" value="<%= todo.get("title") %>" required autofocus>
        <div class="btns">
          <button type="submit" class="save">保存修改</button>
          <a class="cancel" href="${pageContext.request.contextPath}/todoList">取消</a>
        </div>
      </form>
    </div>
  </div>
</body>
</html>
