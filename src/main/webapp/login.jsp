<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>登录</title>
  <style>
    * { margin:0; padding:0; box-sizing:border-box; }
    body {
      font-family:"Microsoft YaHei",sans-serif;
      min-height:100vh;
      display:flex; align-items:center; justify-content:center;
      background:#0b1026;                 /* 深夜背景色 */
      overflow:hidden;                    /* 防止星星溢出出现滚动条 */
      position:relative;
    }
    /* ===== 星空层：两层错开的星点，各自飘动 + 闪烁 ===== */
    .stars {
      position:absolute;
      inset:-60%;                         /* 放大范围，飘动时不露边 */
      pointer-events:none;                /* 不挡住鼠标点击 */
      background-repeat:repeat;
    }
    .stars-1 {
      background-image:
        radial-gradient(1.5px 1.5px at 20px 40px,#fff,transparent),
        radial-gradient(1px 1px at 90px 80px,#cfd8ff,transparent),
        radial-gradient(1.5px 1.5px at 130px 30px,#fff,transparent),
        radial-gradient(1px 1px at 60px 140px,#fff,transparent),
        radial-gradient(2px 2px at 160px 120px,#a9b8ff,transparent),
        radial-gradient(1px 1px at 30px 170px,#fff,transparent);
      background-size:200px 200px;
      animation:drift 40s linear infinite, twinkle 2.4s ease-in-out infinite;
    }
    .stars-2 {
      background-image:
        radial-gradient(1px 1px at 50px 60px,#fff,transparent),
        radial-gradient(1px 1px at 150px 100px,#fff,transparent),
        radial-gradient(1.5px 1.5px at 100px 160px,#e0e7ff,transparent),
        radial-gradient(1px 1px at 180px 40px,#fff,transparent);
      background-size:260px 260px;
      animation:drift 60s linear infinite reverse, twinkle 3.2s ease-in-out infinite .6s;
    }
    @keyframes drift {                     /* 缓慢平移，制造飘动感 */
      from { transform:translate(0,0); }
      to   { transform:translate(120px,90px); }
    }
    @keyframes twinkle {                   /* 明暗交替，制造闪烁感 */
      0%,100% { opacity:.35; }
      50%     { opacity:1; }
    }
    /* ===== 登录卡片：半透明玻璃质感 ===== */
    .card {
      position:relative;                  /* 关键：让卡片盖在星星上面 */
      width:360px;
      background:rgba(255,255,255,.07);
      border:1px solid rgba(255,255,255,.18);
      border-radius:16px;
      padding:36px 32px;
      backdrop-filter:blur(10px);         /* 毛玻璃模糊 */
      box-shadow:0 12px 40px rgba(0,0,0,.4);
      color:#fff;
    }
    .card h2 { text-align:center; margin-bottom:24px; font-size:24px; font-weight:500; }
    .card label { display:block; margin-bottom:6px; color:#d8dcf0; font-size:14px; }
    .card input {
      width:100%; padding:11px 12px; margin-bottom:16px;
      border:1px solid rgba(255,255,255,.25); border-radius:8px;
      background:rgba(255,255,255,.08); color:#fff; font-size:14px;
    }
    .card input::placeholder { color:rgba(255,255,255,.45); }
    .card input:focus { outline:none; border-color:#8b8ff0; background:rgba(255,255,255,.12); }
    .card button {
      width:100%; padding:12px; margin-top:8px;
      background:linear-gradient(135deg,#667eea,#764ba2);
      color:#fff; border:none; border-radius:8px; font-size:16px; cursor:pointer;
    }
    .card button:hover { opacity:.9; }
    .error { color:#ff8a8a; text-align:center; margin-bottom:12px; font-size:14px; }
    .success { color:#7ee0a0; text-align:center; margin-bottom:12px; font-size:14px; }
    .tip { text-align:center; margin-top:18px; font-size:13px; color:#c8cce0; }
    .tip a { color:#a9b8ff; text-decoration:none; }
    .tip a:hover { text-decoration:underline; }
  </style>
</head>
<body>
  <!-- 两层星星，叠在背景上 -->
  <div class="stars stars-1"></div>
  <div class="stars stars-2"></div>

  <div class="card">
    <h2>用户登录</h2>
    <% if (request.getParameter("error") != null) { %>
    <p class="error">账号或密码错误</p>
    <% } %>
    <% if ("1".equals(request.getParameter("success"))) { %>
    <p class="success">注册成功，请登录</p>
    <% } %>
    <form action="login" method="post">
      <label>账号</label>
      <input type="text" name="username" placeholder="请输入账号">
      <label>密码</label>
      <input type="password" name="password" placeholder="请输入密码">
      <button type="submit">登录</button>
    </form>
    <p class="tip">还没有账号？<a href="register.jsp">去注册</a> ｜ <a href="phoneLogin.jsp">手机号登录</a></p>
  </div>
</body>
</html>
