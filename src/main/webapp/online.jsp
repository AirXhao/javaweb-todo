<%@ page contentType="text/html;charset=UTF-8" language="java" session="false" %>
<div class="card">
  <h2>网站在线人数</h2>
  <div style="font-size:56px;color:#667eea;text-align:center">
    <%= application.getAttribute("onlineCount") == null ? 0 : application.getAttribute("onlineCount") %>
  </div>
  <p style="text-align:center;color:#666">当前在线会话数</p>
</div>
