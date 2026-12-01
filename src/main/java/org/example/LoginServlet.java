package org.example;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.ServletException;
import java.io.IOException;
import java.sql.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        int userId = -1;
        String role = null;                                    // 新增①：装身份的变量
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "select id,role from users where username=? and password=?";  // 改②：多查 role
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                userId = rs.getInt("id");
                role = rs.getString("role");                   // 新增③：取出 role
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        if (userId != -1) {
            HttpSession session = req.getSession();
            session.setAttribute("username", username);
            session.setAttribute("userId", userId);
            session.setAttribute("role", role);                // 新增④：存进 Session
            resp.sendRedirect(req.getContextPath() + "/welcome.jsp");
        } else {
            resp.sendRedirect(req.getContextPath() + "/login.jsp?error=1");
        }
    }
}
