package com.vigha.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.nio.file.Path;
import java.nio.file.Paths;

@WebServlet("/uploads/*")
public class ImageServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo();
        if (pathInfo == null || pathInfo.contains("..")) {
            resp.sendError(404);
            return;
        }

        String uploadDir = getServletContext().getRealPath("/uploads/");
        File file = new File(uploadDir + pathInfo);

        if (!file.exists() || !file.isFile()) {
            resp.sendError(404);
            return;
        }

        // Security: ensure file is under uploads directory
        Path filePath = file.toPath().toRealPath();
        Path uploadPath = Paths.get(uploadDir).toRealPath();
        if (!filePath.startsWith(uploadPath)) {
            resp.sendError(403);
            return;
        }

        // Set content type
        String contentType = getServletContext().getMimeType(file.getName());
        if (contentType == null) contentType = "application/octet-stream";
        resp.setContentType(contentType);
        resp.setContentLengthLong(file.length());

        // Cache for 1 hour
        resp.setHeader("Cache-Control", "public, max-age=3600");

        try (InputStream in = new FileInputStream(file); OutputStream out = resp.getOutputStream()) {
            byte[] buf = new byte[8192];
            int len;
            while ((len = in.read(buf)) != -1) out.write(buf, 0, len);
        }
    }
}
