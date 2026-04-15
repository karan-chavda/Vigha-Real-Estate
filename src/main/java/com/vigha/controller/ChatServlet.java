package com.vigha.controller;

import com.vigha.model.ChatConversation;
import com.vigha.model.ChatMessage;
import com.vigha.model.User;
import com.vigha.service.ChatService;
import com.vigha.service.ActivityLogService;
import com.google.gson.Gson;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/user/chat/*")
public class ChatServlet extends HttpServlet {
    private final ChatService chatService = new ChatService();
    private final ActivityLogService activityLog = new ActivityLogService();
    private final Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        String path = req.getPathInfo();
        if (path == null) path = "/";

        switch (path) {
            case "/":
            case "/list":
                List<ChatConversation> convos = chatService.getConversations(user.getUserId());
                req.setAttribute("conversations", convos);
                req.getRequestDispatcher("/WEB-INF/jsp/user/chat.jsp").forward(req, resp);
                break;

            case "/thread":
                int withUserId = parseInt(req.getParameter("with"));
                if (withUserId > 0 && withUserId != user.getUserId()) {
                    int convId = chatService.findOrCreateConversation(user.getUserId(), withUserId);
                    chatService.markAsRead(convId, user.getUserId());
                    List<ChatMessage> messages = chatService.getMessages(convId, 100, 0);
                    List<ChatConversation> allConvos = chatService.getConversations(user.getUserId());
                    req.setAttribute("conversations", allConvos);
                    req.setAttribute("activeConvId", convId);
                    req.setAttribute("messages", messages);
                    req.setAttribute("otherUserId", withUserId);
                    req.getRequestDispatcher("/WEB-INF/jsp/user/chat.jsp").forward(req, resp);
                } else {
                    resp.sendRedirect(req.getContextPath() + "/user/chat");
                }
                break;

            case "/messages":
                // AJAX endpoint for fetching messages
                int cid = parseInt(req.getParameter("convId"));
                int offset = parseInt(req.getParameter("offset"));
                if (cid > 0 && chatService.isParticipant(cid, user.getUserId())) {
                    chatService.markAsRead(cid, user.getUserId());
                    List<ChatMessage> msgs = chatService.getMessages(cid, 50, offset);
                    resp.setContentType("application/json;charset=UTF-8");
                    resp.getWriter().write(gson.toJson(msgs));
                } else {
                    resp.setStatus(403);
                }
                break;

            default:
                resp.sendRedirect(req.getContextPath() + "/user/chat");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        String path = req.getPathInfo();

        if ("/send".equals(path)) {
            int convId = parseInt(req.getParameter("conversationId"));
            String content = req.getParameter("content");
            if (convId > 0 && content != null && !content.trim().isEmpty() && chatService.isParticipant(convId, user.getUserId())) {
                ChatMessage msg = chatService.sendMessage(convId, user.getUserId(), content.trim(), "TEXT");
                activityLog.log(user.getUserId(), "SEND_MESSAGE", "chat", convId, "Sent chat message", req);
                resp.setContentType("application/json;charset=UTF-8");
                Map<String, Object> result = new HashMap<>();
                result.put("success", true);
                result.put("message", msg);
                resp.getWriter().write(gson.toJson(result));
            } else {
                resp.setContentType("application/json;charset=UTF-8");
                resp.getWriter().write("{\"success\":false,\"error\":\"Invalid request\"}");
            }
        }
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
}
