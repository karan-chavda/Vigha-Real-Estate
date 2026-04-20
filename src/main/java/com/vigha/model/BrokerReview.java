package com.vigha.model;

import java.sql.Timestamp;

public class BrokerReview {
    private int reviewId;
    private int brokerUserId;
    private int reviewerId;
    private int rating;
    private String reviewText;
    private Timestamp createdAt;
    private String reviewerName;

    public BrokerReview() {}

    public int getReviewId() { return reviewId; }
    public void setReviewId(int reviewId) { this.reviewId = reviewId; }
    public int getBrokerUserId() { return brokerUserId; }
    public void setBrokerUserId(int brokerUserId) { this.brokerUserId = brokerUserId; }
    public int getReviewerId() { return reviewerId; }
    public void setReviewerId(int reviewerId) { this.reviewerId = reviewerId; }
    public int getRating() { return rating; }
    public void setRating(int rating) { this.rating = rating; }
    public String getReviewText() { return reviewText; }
    public void setReviewText(String reviewText) { this.reviewText = reviewText; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    public String getReviewerName() { return reviewerName; }
    public void setReviewerName(String reviewerName) { this.reviewerName = reviewerName; }
}
