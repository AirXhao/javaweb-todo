<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%
  String username = (String) session.getAttribute("username");
   String keyword = (String) request.getAttribute("keyword");
   if (keyword == null) keyword = "";
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>我的待办</title>
  <style>
    * { margin:0; padding:0; box-sizing:border-box; }
    body { font-family:"Microsoft YaHei",sans-serif; min-height:100vh; background:#f0f2f5; color:#333; }
    .topbar { height:64px; background:linear-gradient(135deg,#667eea,#764ba2); color:#fff;
      display:flex; align-items:center; justify-content:space-between; padding:0 40px; }
    .topbar .logo { font-size:18px; font-weight:bold; }
    .topbar .user { font-size:14px; }
    .topbar .user a { color:#fff; text-decoration:none; margin-left:18px;
      padding:6px 14px; border:1px solid rgba(255,255,255,.7); border-radius:6px; }
    .wrap { max-width:860px; margin:36px auto; padding:0 20px; }
    .page-head { display:flex; align-items:center; justify-content:space-between; margin-bottom:20px; }
    .page-head h1 { font-size:24px; margin-bottom:4px; }
    .page-head p { color:#999; font-size:14px; }
    .back { color:#667eea; text-decoration:none; font-size:14px; }
    .add-form { display:flex; gap:10px; background:#fff; padding:16px;
      border-radius:12px; box-shadow:0 2px 12px rgba(0,0,0,.05); margin-bottom:20px; }
    .add-form input { flex:1; padding:12px 14px; border:1px solid #ddd; border-radius:8px; font-size:14px; }
    .add-form button { padding:0 24px; border:none; border-radius:8px;
      background:#667eea; color:#fff; font-size:14px; cursor:pointer; }
    .list { list-style:none; }
    .list li { background:#fff; border-radius:10px; padding:16px 20px; margin-bottom:10px;
      display:flex; align-items:center; gap:12px; box-shadow:0 2px 8px rgba(0,0,0,.04); }
    .list li .mark { width:22px; height:22px; border-radius:50%; border:2px solid #667eea; flex-shrink:0; }
    .list li.done .mark { background:#667eea; }
    .list li .body { flex:1; }
    .list li .body span { font-size:15px; }
    .list li.done .body span { color:#bbb; text-decoration:line-through; }
    .list li .body small { display:block; color:#aaa; font-size:12px; margin-top:4px; }
    .ops a { text-decoration:none; font-size:13px; margin-left:12px; }
    .ops a.toggle { color:#667eea; }
    .ops a.del { color:#f5222d; }
    .empty { text-align:center; color:#aaa; padding:60px 0; background:#fff; border-radius:12px; }
    .search-form { display:flex; gap:10px; align-items:center; margin-bottom:20px; }
    .search-form input { flex:1; padding:11px 14px; border:1px solid #ddd;
      border-radius:8px; font-size:14px; }
    .search-form button { padding:11px 22px; border:none; border-radius:8px;
      background:#764ba2; color:#fff; font-size:14px; cursor:pointer; }
    .search-form .clear { color:#667eea; text-decoration:none; font-size:13px; white-space:nowrap; }
    .ops a.edit { color:#38b48b; }
  </style>
</head>
<body>
  <div class="topbar">
    <div class="logo">待办管理系统</div>
    <div class="user">你好，<%= username %>
      <a href="${pageContext.request.contextPath}/logout">退出登录</a></div>
  </div>
  <div class="wrap">
    <div class="page-head">
      <div><h1>我的待办</h1><p>把要做的事都记下来</p></div>
      <a class="back" href="${pageContext.request.contextPath}/welcome.jsp">← 返回工作台</a>
    </div>
    <form class="add-form" action="${pageContext.request.contextPath}/addTodo" method="post">
      <input type="text" name="title" placeholder="输入新任务，回车添加..." required>
      <button type="submit">添加任务</button>
    </form>
    <form class="search-form" action="${pageContext.request.contextPath}/todoList" method="get">
      <input type="text" name="keyword" value="<%= keyword %>" placeholder="搜索任务标题...">
      <button type="submit">搜索</button>
      <% if (!keyword.isEmpty()) { %>
      <a class="clear" href="${pageContext.request.contextPath}/todoList">清除</a>
      <% } %>
    </form>
    <%
      List<Map<String,Object>> todos = (List<Map<String,Object>>) request.getAttribute("todos");
      if (todos == null || todos.isEmpty()) {
    %>
    <div class="empty">还没有任务，在上面输入框添加第一条吧</div>
    <% } else { %>
    <ul class="list">
      <% for (Map<String,Object> t : todos) {
           boolean done = (Boolean) t.get("done");
      %>
      <li class="<%= done ? "done" : "" %>">
        <div class="mark"></div>
        <div class="body">
          <span><%= t.get("title") %></span>
          <small><%= t.get("time") %></small>
        </div>
        <div class="ops">
          <a class="toggle" href="${pageContext.request.contextPath}/toggleTodo?id=<%= t.get("id") %>"><%= done ? "撤销" : "完成" %></a>
          <a class="edit" href="${pageContext.request.contextPath}/editTodo?id=<%= t.get("id") %>">编辑</a>
          <a class="del" href="${pageContext.request.contextPath}/deleteTodo?id=<%= t.get("id") %>">删除</a>
        </div>
      </li>
      <% } %>
    </ul>
    <% } %>
  </div>
</body>
</html>
