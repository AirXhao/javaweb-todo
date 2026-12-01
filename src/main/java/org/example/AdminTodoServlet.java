package org.example;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.ServletException;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/admin/todoList")
public class AdminTodoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        List<Map<String, Object>> list = new ArrayList<>();
        // 联表：把任务的 user_id 对应到 users 表的 username
        String sql = "select u.username, t.title, t.done, t.create_time " +
                "from todos t join users u on t.user_id = u.id " +
                "order by t.create_time desc";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> m = new HashMap<>();
                    m.put("username", rs.getString("username"));
                    m.put("title", rs.getString("title"));
                    m.put("done", rs.getBoolean("done"));
                    m.put("time", rs.getString("create_time"));
                    list.add(m);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        req.setAttribute("list", list);
        req.getRequestDispatcher("/admin/admin.jsp").forward(req, resp);
    }
}
