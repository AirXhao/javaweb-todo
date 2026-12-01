package org.example;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.ServletException;
import java.io.IOException;
import java.sql.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String confirm = req.getParameter("confirm");

        // 第 1 关：两次密码是否一致
        if (!password.equals(confirm)) {
            resp.sendRedirect(req.getContextPath() + "/register.jsp?error=1");
            return;
        }

        // 第 2 关：用户名是否已被注册
        boolean exists = false;
        String checkSql = "select count(*) from users where username=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(checkSql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                exists = rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        if (exists) {
            resp.sendRedirect(req.getContextPath() + "/register.jsp?error=2");
            return;
        }

        // 第 3 关：写入数据库
        boolean ok = false;
        String insertSql = "insert into users(username, password) values(?,?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(insertSql)) {
            ps.setString(1, username);
            ps.setString(2, password);
            ok = ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        if (ok) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp?success=1");
        } else {
            resp.sendRedirect(req.getContextPath() + "/register.jsp?error=3");
        }
    }
}
