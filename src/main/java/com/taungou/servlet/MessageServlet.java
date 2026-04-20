package com.taungou.servlet;

import com.taungou.constant.Constants;
import com.taungou.constant.PageResult;
import com.taungou.entity.Message;
import com.taungou.entity.User;
import com.taungou.service.MessageService;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/message")
public class MessageServlet extends HttpServlet {
    private MessageService messageService = new MessageService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int pageNum = Constants.DEFAULT_PAGE_NUM;
        int pageSize = Constants.PAGE_SIZE;
        
        String pageNumStr = req.getParameter("page");
        if (pageNumStr != null && !pageNumStr.trim().isEmpty()) {
            try {
                pageNum = Integer.parseInt(pageNumStr);
                if (pageNum < 1) {
                    pageNum = Constants.DEFAULT_PAGE_NUM;
                }
            } catch (NumberFormatException e) {
                pageNum = Constants.DEFAULT_PAGE_NUM;
            }
        }
        
        PageResult<Message> pageResult = messageService.findAllWithPage(pageNum, pageSize);
        req.setAttribute("pageResult", pageResult);
        req.setAttribute("messages", pageResult.getData());
        req.getRequestDispatcher("/forum.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession(false);
        User user = (User) (session != null ? session.getAttribute("user") : null);

        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/jsp/login.jsp");
            return;
        }

        String content = req.getParameter("content");
        Message message = new Message();
        message.setUserId(user.getId());
        message.setContent(content);

        messageService.addMessage(message);
        resp.sendRedirect(req.getContextPath() + "/message");
    }
}
