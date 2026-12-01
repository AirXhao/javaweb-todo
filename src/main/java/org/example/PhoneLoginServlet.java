package org.example;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.ServletException;
import java.io.IOException;
import java.sql.*;

@WebServlet("/phoneLogin")
public class PhoneLoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String phone = req.getParameter("phone");
        String code = req.getParameter("code");

        // 第1关：验证码比对 + 手机号匹配 + 5分钟有效期
        String savedCode = (String) req.getSession().getAttribute("smsCode");
        String savedPhone = (String) req.getSession().getAttribute("smsPhone");
        Long sendTime = (Long) req.getSession().getAttribute("smsTime");
        boolean ok = code != null && code.equals(savedCode)
                && phone != null && phone.equals(savedPhone)
                && sendTime != null
                && System.currentTimeMillis() - sendTime < 5 * 60 * 1000;

        if (!ok) {
            resp.sendRedirect(req.getContextPath() + "/phoneLogin.jsp?error=1");
            return;
        }

        // 用完即毁：验证码立刻失效
        req.getSession().removeAttribute("smsCode");

        // 第2关：查用户，没有就自动注册
        String username = null;
        try (Connection conn = DBUtil.getConnection()) {
            try (PreparedStatement ps = conn.prepareStatement("select username from users where phone=?")) {
                ps.setString(1, phone);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) username = rs.getString("username");
                }
            }
            if (username == null) {
                username = "用户" + phone.substring(phone.length() - 4);
                try (PreparedStatement ps = conn.prepareStatement(
                        "insert into users(username,password,phone) values(?,?,?)")) {
                    ps.setString(1, username);
                    ps.setString(2, "123456");
                    ps.setString(3, phone);
                    ps.executeUpdate();
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        // 第3关：写登录Session，跳转
        req.getSession().setAttribute("username", username);
        resp.sendRedirect(req.getContextPath() + "/welcome.jsp");
    }
}
