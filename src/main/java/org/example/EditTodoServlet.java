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

@WebServlet("/editTodo")
public class EditTodoServlet extends HttpServlet {

    // doGet：查出这条任务，显示编辑表单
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
        int id = Integer.parseInt(req.getParameter("id"));

        Map<String, Object> todo = null;
        String sql = "select id,title from todos where id=? and user_id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.setInt(2, userId);                    // 关键：只查自己的任务
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    todo = new HashMap<>();
                    todo.put("id", rs.getInt("id"));
                    todo.put("title", rs.getString("title"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        if (todo == null) {                          // 查不到（别人的/已删）就退回列表
            resp.sendRedirect(req.getContextPath() + "/todoList");
            return;
        }
        req.setAttribute("todo", todo);
        req.getRequestDispatcher("/edit.jsp").forward(req, resp);
    }

    // doPost：保存修改
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        int userId = (Integer) session.getAttribute("userId");
        int id = Integer.parseInt(req.getParameter("id"));
        String title = req.getParameter("title");

        String sql = "update todos set title=? where id=? and user_id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, title);
            ps.setInt(2, id);
            ps.setInt(3, userId);                    // 关键：只能改自己的
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        resp.sendRedirect(req.getContextPath() + "/todoList");
    }
}
