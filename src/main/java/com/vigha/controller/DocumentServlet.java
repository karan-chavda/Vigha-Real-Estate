package com.vigha.controller;

import com.vigha.model.User;
import com.vigha.model.PropertyDocument;
import com.vigha.service.DocumentService;
import com.vigha.service.PropertyService;
import com.vigha.service.ActivityLogService;
import com.vigha.service.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

@WebServlet("/user/documents/*")
@MultipartConfig(maxFileSize = 10485760, maxRequestSize = 20971520) // 10MB per file, 20MB total
public class DocumentServlet extends HttpServlet {
    private final DocumentService docService = new DocumentService();
    private final PropertyService propertyService = new PropertyService();
    private final ActivityLogService activityLog = new ActivityLogService();
    private final UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        String path = req.getPathInfo();
        if (path == null) path = "/";

        if ("/download".equals(path)) {
            int docId = parseInt(req.getParameter("id"));
            if (docId > 0 && docService.canAccess(docId, user.getUserId())) {
                PropertyDocument doc = docService.findById(docId);
                if (doc != null) {
                    String uploadDir = getServletContext().getRealPath("/uploads/");
                    File file = new File(uploadDir + doc.getFilePath());
                    if (file.exists()) {
                        resp.setContentType(doc.getFileType() != null ? doc.getFileType() : "application/octet-stream");
                        resp.setHeader("Content-Disposition", "attachment; filename=\"" + doc.getFileName() + "\"");
                        resp.setContentLengthLong(file.length());
                        try (InputStream in = new FileInputStream(file); OutputStream out = resp.getOutputStream()) {
                            byte[] buf = new byte[8192];
                            int len;
                            while ((len = in.read(buf)) != -1) out.write(buf, 0, len);
                        }
                        return;
                    }
                }
            }
            resp.sendError(404, "Document not found or access denied");
        } else if ("/manage".equals(path)) {
            int propertyId = parseInt(req.getParameter("propertyId"));
            req.setAttribute("propertyId", propertyId);
            req.setAttribute("property", propertyService.findById(propertyId));
            req.setAttribute("documents", docService.findByPropertyOwner(propertyId));
            req.setAttribute("users", userService.findAll());
            req.getRequestDispatcher("/WEB-INF/jsp/user/documents.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        String path = req.getPathInfo();

        if ("/upload".equals(path)) {
            int propertyId = parseInt(req.getParameter("propertyId"));
            String accessLevel = req.getParameter("accessLevel");
            String description = req.getParameter("description");
            Part filePart = req.getPart("file");

            if (filePart != null && filePart.getSize() > 0) {
                String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                String uploadDir = getServletContext().getRealPath("/uploads/documents/" + propertyId + "/");
                Files.createDirectories(Paths.get(uploadDir));
                String filePath = "documents/" + propertyId + "/" + System.currentTimeMillis() + "_" + fileName;
                filePart.write(getServletContext().getRealPath("/uploads/" + filePath));

                PropertyDocument doc = new PropertyDocument();
                doc.setPropertyId(propertyId);
                doc.setUploadedBy(user.getUserId());
                doc.setFileName(fileName);
                doc.setFilePath(filePath);
                doc.setFileType(filePart.getContentType());
                doc.setFileSize(filePart.getSize());
                doc.setAccessLevel(accessLevel != null ? accessLevel : "PRIVATE");
                doc.setDescription(description);

                int docId = docService.upload(doc);
                if (docId > 0) {
                    activityLog.log(user.getUserId(), "UPLOAD_DOC", "document", docId, "Uploaded document: " + fileName, req);

                    // Grant access to specified users
                    String[] grantUserIds = req.getParameterValues("grantUserId");
                    if (grantUserIds != null && "RESTRICTED".equals(accessLevel)) {
                        for (String uid : grantUserIds) {
                            docService.grantAccess(docId, parseInt(uid), user.getUserId());
                        }
                    }
                }
            }
            resp.sendRedirect(req.getContextPath() + "/user/documents/manage?propertyId=" + propertyId);
        } else if ("/access".equals(path)) {
            int docId = parseInt(req.getParameter("documentId"));
            String action = req.getParameter("action");
            int targetUserId = parseInt(req.getParameter("userId"));

            if ("grant".equals(action)) {
                docService.grantAccess(docId, targetUserId, user.getUserId());
            } else if ("revoke".equals(action)) {
                docService.revokeAccess(docId, targetUserId);
            } else if ("updateLevel".equals(action)) {
                String level = req.getParameter("level");
                docService.updateAccessLevel(docId, level);
            }

            int propertyId = parseInt(req.getParameter("propertyId"));
            resp.sendRedirect(req.getContextPath() + "/user/documents/manage?propertyId=" + propertyId);
        } else if ("/delete".equals(path)) {
            int docId = parseInt(req.getParameter("documentId"));
            int propertyId = parseInt(req.getParameter("propertyId"));
            docService.delete(docId);
            activityLog.log(user.getUserId(), "DELETE_DOC", "document", docId, "Deleted document", req);
            resp.sendRedirect(req.getContextPath() + "/user/documents/manage?propertyId=" + propertyId);
        }
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
}
