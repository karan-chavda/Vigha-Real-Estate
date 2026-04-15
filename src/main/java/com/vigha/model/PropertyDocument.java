package com.vigha.model;

import java.sql.Timestamp;

public class PropertyDocument {
    private int documentId;
    private int propertyId;
    private int uploadedBy;
    private String uploaderName;
    private String fileName;
    private String filePath;
    private String fileType;
    private long fileSize;
    private String accessLevel; // PUBLIC, PRIVATE, RESTRICTED
    private String description;
    private Timestamp createdAt;

    public int getDocumentId() { return documentId; }
    public void setDocumentId(int documentId) { this.documentId = documentId; }
    public int getPropertyId() { return propertyId; }
    public void setPropertyId(int propertyId) { this.propertyId = propertyId; }
    public int getUploadedBy() { return uploadedBy; }
    public void setUploadedBy(int uploadedBy) { this.uploadedBy = uploadedBy; }
    public String getUploaderName() { return uploaderName; }
    public void setUploaderName(String uploaderName) { this.uploaderName = uploaderName; }
    public String getFileName() { return fileName; }
    public void setFileName(String fileName) { this.fileName = fileName; }
    public String getFilePath() { return filePath; }
    public void setFilePath(String filePath) { this.filePath = filePath; }
    public String getFileType() { return fileType; }
    public void setFileType(String fileType) { this.fileType = fileType; }
    public long getFileSize() { return fileSize; }
    public void setFileSize(long fileSize) { this.fileSize = fileSize; }
    public String getAccessLevel() { return accessLevel; }
    public void setAccessLevel(String accessLevel) { this.accessLevel = accessLevel; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public String getFormattedSize() {
        if (fileSize < 1024) return fileSize + " B";
        if (fileSize < 1024 * 1024) return String.format("%.1f KB", fileSize / 1024.0);
        return String.format("%.1f MB", fileSize / (1024.0 * 1024));
    }

    public String getFileIcon() {
        if (fileType == null) return "description";
        if (fileType.contains("pdf")) return "picture_as_pdf";
        if (fileType.contains("image")) return "image";
        if (fileType.contains("word") || fileType.contains("doc")) return "article";
        if (fileType.contains("excel") || fileType.contains("sheet")) return "table_chart";
        return "description";
    }
}
