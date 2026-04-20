package com.vigha.model;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.List;

public class PriceNegotiation {
    private int negotiationId;
    private int propertyId;
    private int buyerId;
    private int sellerId;
    private String status;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    // Transient
    private String buyerName;
    private String sellerName;
    private String propertyName;
    private String currencySymbol;
    private List<NegotiationOffer> offers;

    public PriceNegotiation() {}

    public int getNegotiationId() { return negotiationId; }
    public void setNegotiationId(int negotiationId) { this.negotiationId = negotiationId; }
    public int getPropertyId() { return propertyId; }
    public void setPropertyId(int propertyId) { this.propertyId = propertyId; }
    public int getBuyerId() { return buyerId; }
    public void setBuyerId(int buyerId) { this.buyerId = buyerId; }
    public int getSellerId() { return sellerId; }
    public void setSellerId(int sellerId) { this.sellerId = sellerId; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    public Timestamp getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }
    public String getBuyerName() { return buyerName; }
    public void setBuyerName(String buyerName) { this.buyerName = buyerName; }
    public String getSellerName() { return sellerName; }
    public void setSellerName(String sellerName) { this.sellerName = sellerName; }
    public String getPropertyName() { return propertyName; }
    public void setPropertyName(String propertyName) { this.propertyName = propertyName; }
    public String getCurrencySymbol() { return currencySymbol != null ? currencySymbol : "₹"; }
    public void setCurrencySymbol(String currencySymbol) { this.currencySymbol = currencySymbol; }
    public List<NegotiationOffer> getOffers() { return offers; }
    public void setOffers(List<NegotiationOffer> offers) { this.offers = offers; }

    public static class NegotiationOffer {
        private int offerId;
        private int negotiationId;
        private int offeredBy;
        private BigDecimal amount;
        private String message;
        private String status;
        private Timestamp createdAt;
        private String offeredByName;

        public int getOfferId() { return offerId; }
        public void setOfferId(int offerId) { this.offerId = offerId; }
        public int getNegotiationId() { return negotiationId; }
        public void setNegotiationId(int negotiationId) { this.negotiationId = negotiationId; }
        public int getOfferedBy() { return offeredBy; }
        public void setOfferedBy(int offeredBy) { this.offeredBy = offeredBy; }
        public BigDecimal getAmount() { return amount; }
        public void setAmount(BigDecimal amount) { this.amount = amount; }
        public String getMessage() { return message; }
        public void setMessage(String message) { this.message = message; }
        public String getStatus() { return status; }
        public void setStatus(String status) { this.status = status; }
        public Timestamp getCreatedAt() { return createdAt; }
        public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
        public String getOfferedByName() { return offeredByName; }
        public void setOfferedByName(String offeredByName) { this.offeredByName = offeredByName; }
    }
}
