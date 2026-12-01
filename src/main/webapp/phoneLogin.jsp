<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>手机号登录</title>
  <style>
    * { margin:0; padding:0; box-sizing:border-box; }
    body {
      font-family:"Microsoft YaHei",sans-serif;
      min-height:100vh;
      display:flex; align-items:center; justify-content:center;
      background:#0b1026; overflow:hidden; position:relative;
    }
    .stars { position:absolute; inset:-60%; pointer-events:none; background-repeat:repeat; }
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
    @keyframes drift { from{transform:translate(0,0)} to{transform:translate(120px,90px)} }
    @keyframes twinkle { 0%,100%{opacity:.35} 50%{opacity:1} }
    .card {
      position:relative; width:360px; padding:36px 32px;
      background:rgba(255,255,255,.07); border:1px solid rgba(255,255,255,.18);
      border-radius:16px; backdrop-filter:blur(10px);
      box-shadow:0 12px 40px rgba(0,0,0,.4); color:#fff;
    }
    .card h2 { text-align:center; margin-bottom:24px; font-size:24px; font-weight:500; }
    .card label { display:block; margin-bottom:6px; color:#d8dcf0; font-size:14px; }
    .card input {
      width:100%; padding:11px 12px; margin-bottom:12px;
      border:1px solid rgba(255,255,255,.25); border-radius:8px;
      background:rgba(255,255,255,.08); color:#fff; font-size:14px;
    }
    .card input::placeholder { color:rgba(255,255,255,.45); }
    .card input:focus { outline:none; border-color:#8b8ff0; background:rgba(255,255,255,.12); }
    .card button {
      width:100%; padding:11px; margin-top:6px;
      background:linear-gradient(135deg,#667eea,#764ba2);
      color:#fff; border:none; border-radius:8px; font-size:15px; cursor:pointer;
    }
    .card button:hover { opacity:.9; }
    #codeBtn { background:#764ba2; }
    #codeBtn:disabled { background:#555; cursor:not-allowed; }
    .error { color:#ff8a8a; text-align:center; margin-bottom:12px; font-size:14px; }
    .tip { text-align:center; margin-top:18px; font-size:13px; color:#c8cce0; }
    .tip a { color:#a9b8ff; text-decoration:none; }
    .tip a:hover { text-decoration:underline; }
  </style>
</head>
<body>
  <div class="stars stars-1"></div>
  <div class="stars stars-2"></div>
  <div class="card">
    <h2>手机号登录</h2>
    <% if ("1".equals(request.getParameter("error"))) { %>
    <p class="error">验证码错误或已过期</p>
    <% } %>
    <form action="phoneLogin" method="post" id="f">
      <label>手机号</label>
      <input type="text" name="phone" id="phone" placeholder="请输入11位手机号">
      <label>验证码</label>
      <input type="text" name="code" placeholder="请输入6位验证码">
      <button type="button" id="codeBtn" onclick="sendCode()">获取验证码</button>
      <button type="submit">登录 / 注册</button>
    </form>
    <p class="tip"><a href="login.jsp">返回账号密码登录</a></p>
  </div>
  <script>
    function sendCode() {
      var phone = document.getElementById('phone').value;
      var btn = document.getElementById('codeBtn');
      fetch('sendCode', {
        method: 'POST',
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: 'phone=' + encodeURIComponent(phone)
      }).then(function(r) { return r.text(); })
        .then(function(msg) { alert(msg); });
      var i = 60;
      btn.disabled = true;
      var t = setInterval(function() {
        btn.innerText = (--i) + '秒后重发';
        if (i <= 0) { clearInterval(t); btn.disabled = false; btn.innerText = '获取验证码'; }
      }, 1000);
    }
  </script>
</body>
</html>
