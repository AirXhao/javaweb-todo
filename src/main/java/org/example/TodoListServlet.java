package org.example;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.ServletException;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/todoList")
public class TodoListServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        int userId = (Integer) session.getAttribute("userId");
            String keyword = req.getParameter("keyword");
            if (keyword == null) keyword = "";
        List<Map<String, Object>> todos = new ArrayList<>();
        String sql = "select id,title,done,create_time from todos where user_id=? ";
        if (!keyword.trim().isEmpty()) {
            sql += "and title like ? ";          // 有关键词才加模糊条件
        }
        sql += "order by done asc,id desc";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            if (!keyword.trim().isEmpty()) {
                ps.setString(2, "%" + keyword + "%");   // % 是通配符，前后都要
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> m = new HashMap<>();
                    m.put("id", rs.getInt("id"));
                    m.put("title", rs.getString("title"));
                    m.put("done", rs.getBoolean("done"));
                    m.put("time", rs.getString("create_time"));
                    todos.add(m);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        req.setAttribute("keyword", keyword);
        req.setAttribute("todos", todos);
        req.getRequestDispatcher("/todo.jsp").forward(req, resp);
    }
}
