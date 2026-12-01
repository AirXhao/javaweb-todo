package org.example;

import javax.servlet.ServletContext;
import javax.servlet.annotation.WebListener;
import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;

@WebListener
public class OnlineCountListener implements HttpSessionListener {

    @Override
    public void sessionCreated(HttpSessionEvent se) {
        ServletContext ctx = se.getSession().getServletContext();
        Object obj = ctx.getAttribute("onlineCount");
        int count = obj == null ? 0 : (Integer) obj;
        ctx.setAttribute("onlineCount", count + 1);
        System.out.println("【Listener】新会话，当前在线会话数：" + (count + 1));
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        ServletContext ctx = se.getSession().getServletContext();
        Object obj = ctx.getAttribute("onlineCount");
        int count = obj == null ? 0 : (Integer) obj;
        int left = Math.max(0, count - 1);
        ctx.setAttribute("onlineCount", left);
        System.out.println("【Listener】会话销毁，当前在线会话数：" + left);
    }
}
