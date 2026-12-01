<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  // TODO 下一步：用 ServletContext 计数器统计真实人数，这里先放占位
  int eggCount = 1;
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>彩蛋</title>
  <style>
    * { margin:0; padding:0; box-sizing:border-box; }
    body {
      font-family:"Microsoft YaHei",sans-serif;
      min-height:100vh; display:flex; align-items:center; justify-content:center;
      background:#0b1026; overflow:hidden; position:relative; color:#fff;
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
      position:relative; z-index:1; width:400px; padding:30px 28px;
      background:rgba(255,255,255,.07); border:1px solid rgba(255,255,255,.18);
      border-radius:16px; backdrop-filter:blur(10px);
      box-shadow:0 12px 40px rgba(0,0,0,.4); text-align:center;
    }
    .card .star { color:#ffd700; font-size:30px;
      animation:twinkle 1.4s ease-in-out infinite; }
    .card h2 { margin:10px 0 14px; font-size:22px; font-weight:600;
      color:#ffe58f; }
    .card p { color:#d8dcf0; font-size:14px; line-height:2; }
    .card p.count { color:#fff; font-size:15px; margin:12px 0; }
    .card p.count b { color:#ffd700; font-size:22px; margin:0 4px; }
    .card .wish { margin-top:14px; font-size:15px; color:#a9b8ff;
      letter-spacing:1px; }
    .card img { width:270px; margin-top:18px; border-radius:12px;
      border:2px solid rgba(255,255,255,.2); }
  </style>
</head>
<body>
  <div class="stars stars-1"></div>
  <div class="stars stars-2"></div>

  <div class="card">
    <div class="star">★</div>
    <h2>恭喜你有缘者</h2>
    <p>成功发现了彩蛋！</p>
    <p class="count">你是第 <b><%= eggCount %></b> 个发现彩蛋的有缘者</p>
    <p class="wish">祝你的未来，是星辰大海！</p>
    <img src="${pageContext.request.contextPath}/img/fish-rice.jpg" alt="吃白饭的大肥鱼">
  </div>
</body>
</html>
