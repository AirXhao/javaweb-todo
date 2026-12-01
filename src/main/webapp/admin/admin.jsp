<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%
  List<Map<String,Object>> list = (List<Map<String,Object>>) request.getAttribute("list");
  int total = list == null ? 0 : list.size();
  int doneCount = 0;
  if (list != null) {
    for (Map<String,Object> m : list) {
      if ((Boolean) m.get("done")) doneCount++;
    }
  }
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>管理后台</title>
  <style>
    * { margin:0; padding:0; box-sizing:border-box; }
    body { font-family:"Microsoft YaHei",sans-serif; min-height:100vh; background:#f0f2f5; color:#333; }
    .topbar { height:64px; background:linear-gradient(135deg,#667eea,#764ba2); color:#fff;
      display:flex; align-items:center; justify-content:space-between; padding:0 40px; }
    .topbar .logo { font-size:18px; font-weight:bold; }
    .topbar a { color:#fff; text-decoration:none; margin-left:18px;
      padding:6px 14px; border:1px solid rgba(255,255,255,.7); border-radius:6px; font-size:14px; }
    .wrap { max-width:960px; margin:36px auto; padding:0 20px; }
    .page-head { display:flex; align-items:center; justify-content:space-between; margin-bottom:20px; }
    .page-head h1 { font-size:24px; margin-bottom:4px; }
    .page-head p { color:#999; font-size:14px; }
    .stats { display:grid; grid-template-columns:repeat(3,1fr); gap:16px; margin-bottom:20px; }
    .stat { background:#fff; border-radius:12px; padding:20px; box-shadow:0 2px 12px rgba(0,0,0,.05); }
    .stat span { color:#999; font-size:13px; }
    .stat b { display:block; font-size:28px; margin-top:6px; }
    .panel { background:#fff; border-radius:12px; padding:24px; box-shadow:0 2px 12px rgba(0,0,0,.05); }
    table { width:100%; border-collapse:collapse; }
    th,td { padding:13px 12px; border-bottom:1px solid #eee; text-align:left; font-size:14px; }
    th { background:#f7f7fb; color:#666; }
    td.done { color:#bbb; text-decoration:line-through; }
    .tag { font-size:12px; padding:3px 10px; border-radius:12px; background:#e6f7ed; color:#52a86a; }
    .tag.no { background:#f0f0f0; color:#999; }
  </style>
</head>
<body>
  <div class="topbar">
    <div class="logo">待办管理系统 · 管理后台</div>
    <a href="${pageContext.request.contextPath}/welcome.jsp">返回工作台</a>
  </div>
  <div class="wrap">
    <div class="page-head">
      <div><h1>所有用户的待办</h1><p>全局概览</p></div>
    </div>
    <div class="stats">
      <div class="stat"><span>任务总数</span><b><%= total %></b></div>
      <div class="stat"><span>已完成</span><b style="color:#52a86a"><%= doneCount %></b></div>
      <div class="stat"><span>未完成</span><b style="color:#f59e42"><%= total - doneCount %></b></div>
    </div>
    <div class="panel">
      <table>
        <tr><th>用户</th><th>任务</th><th>状态</th><th>创建时间</th></tr>
        <%
          if (list != null) {
            for (Map<String,Object> m : list) {
              boolean done = (Boolean) m.get("done");
        %>
        <tr>
          <td><%= m.get("username") %></td>
          <td class="<%= done ? "done" : "" %>"><%= m.get("title") %></td>
          <td><span class="tag <%= done ? "" : "no" %>"><%= done ? "已完成" : "未完成" %></span></td>
          <td><%= m.get("time") %></td>
        </tr>
        <% } } %>
      </table>
    </div>
  </div>
</body>
</html>
