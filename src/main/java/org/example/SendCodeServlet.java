package org.example;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Random;

@WebServlet("/sendCode")
public class SendCodeServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");
        String phone = req.getParameter("phone");
        PrintWriter out = resp.getWriter();

        // 第1关：手机号格式（1开头 + 10位数字）
        if (phone == null || !phone.matches("1[0-9]{10}")) {
            out.print("手机号格式不正确");
            return;
        }

        // 第2关：60秒频率限制
        Long last = (Long) req.getSession().getAttribute("smsTime");
        if (last != null && System.currentTimeMillis() - last < 60 * 1000) {
            out.print("发送太频繁，请60秒后再试");
            return;
        }

        // 生成6位验证码
        String code = String.format("%06d", new Random().nextInt(1000000));

        // 存Session：码 + 手机号 + 时间
        req.getSession().setAttribute("smsCode", code);
        req.getSession().setAttribute("smsPhone", phone);
        req.getSession().setAttribute("smsTime", System.currentTimeMillis());

        // 学习版：打印到控制台（真实项目这里调短信服务）
        System.out.println("【验证码】" + phone + " 的验证码是：" + code);
        out.print("验证码已发送，请查看IDEA控制台");
    }
}
