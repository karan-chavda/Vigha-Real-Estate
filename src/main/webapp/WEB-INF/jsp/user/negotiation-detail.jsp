<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<c:set var="neg" value="${negotiation}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - Negotiation Details</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-lg">
    <a href="${pageContext.request.contextPath}/user/negotiations/list" class="text-sm text-slate-500 font-bold flex items-center gap-1 mb-4"><span class="material-symbols-outlined text-lg">arrow_back</span>Back to Negotiations</a>
    <div class="bg-white dark:bg-surface-dark rounded-2xl p-5 border border-slate-100 dark:border-slate-700 shadow-sm mb-4 animate-fade-in">
        <h2 class="font-bold text-lg text-slate-800 dark:text-white">${neg.propertyName}</h2>
        <p class="text-sm text-slate-500 mt-1">${neg.buyerName} ↔ ${neg.sellerName}</p>
        <c:choose>
            <c:when test="${neg.status == 'OPEN'}"><span class="inline-block mt-2 px-3 py-1 bg-amber-100 text-amber-700 text-xs font-bold rounded-full">Negotiating</span></c:when>
            <c:when test="${neg.status == 'ACCEPTED'}"><span class="inline-block mt-2 px-3 py-1 bg-emerald-100 text-emerald-700 text-xs font-bold rounded-full">Deal Agreed</span></c:when>
        </c:choose>
    </div>

    <!-- Offer Timeline -->
    <div class="space-y-3 mb-6">
        <c:forEach var="offer" items="${neg.offers}">
            <div class="relative pl-8">
                <div class="absolute left-0 top-2 w-6 h-6 rounded-full ${offer.offeredBy == user.getUserId() ? 'bg-primary' : 'bg-blue-500'} flex items-center justify-center">
                    <span class="material-symbols-outlined text-white text-[14px]">${offer.offeredBy == user.getUserId() ? 'arrow_upward' : 'arrow_downward'}</span>
                </div>
                <div class="bg-white dark:bg-surface-dark rounded-2xl p-4 border border-slate-100 dark:border-slate-700 shadow-sm ${offer.status == 'ACCEPTED' ? 'border-emerald-300 bg-emerald-50/50' : ''}">
                    <div class="flex items-center justify-between">
                        <span class="text-lg font-extrabold ${offer.offeredBy == user.getUserId() ? 'text-primary' : 'text-blue-600'}">${neg.currencySymbol}<fmt:formatNumber value="${offer.amount}" pattern="#,##,##0"/></span>
                        <span class="text-[10px] text-slate-400"><fmt:formatDate value="${offer.createdAt}" pattern="MMM dd, h:mm a"/></span>
                    </div>
                    <p class="text-xs text-slate-500 mt-1">by ${offer.offeredByName}</p>
                    <c:if test="${not empty offer.message}"><p class="text-sm text-slate-600 dark:text-slate-400 mt-2">${offer.message}</p></c:if>
                    <c:if test="${offer.status == 'ACCEPTED'}"><span class="text-xs font-bold text-emerald-600 mt-1 inline-block">✓ ACCEPTED</span></c:if>
                    <c:if test="${offer.status == 'REJECTED'}"><span class="text-xs font-bold text-red-500 mt-1 inline-block">✗ REJECTED</span></c:if>

                    <!-- Accept/Reject buttons for the OTHER party's offers -->
                    <c:if test="${offer.status == 'PENDING' && offer.offeredBy != user.getUserId() && neg.status == 'OPEN'}">
                        <div class="flex gap-2 mt-3">
                            <form action="${pageContext.request.contextPath}/user/negotiations/accept" method="post" class="inline">
                                <input type="hidden" name="_csrf" value="${_csrf}"/>
                                <input type="hidden" name="offerId" value="${offer.offerId}"/>
                                <button class="px-4 py-2 bg-emerald-600 text-white text-xs font-bold rounded-lg">Accept</button>
                            </form>
                            <form action="${pageContext.request.contextPath}/user/negotiations/reject" method="post" class="inline">
                                <input type="hidden" name="_csrf" value="${_csrf}"/>
                                <input type="hidden" name="offerId" value="${offer.offerId}"/>
                                <button class="px-4 py-2 bg-red-50 text-red-600 text-xs font-bold rounded-lg">Reject</button>
                            </form>
                        </div>
                    </c:if>
                </div>
            </div>
        </c:forEach>
    </div>

    <!-- Counter Offer Form -->
    <c:if test="${neg.status == 'OPEN'}">
        <div class="bg-white dark:bg-surface-dark rounded-2xl p-5 border border-slate-100 dark:border-slate-700 shadow-sm animate-slide-up">
            <h3 class="font-bold text-sm text-slate-800 dark:text-white mb-3">Submit ${neg.buyerId == user.getUserId() ? 'New Offer' : 'Counter Offer'}</h3>
            <form action="${pageContext.request.contextPath}/user/negotiations/offer" method="post">
                <input type="hidden" name="_csrf" value="${_csrf}"/>
                <input type="hidden" name="negotiationId" value="${neg.negotiationId}"/>
                <div class="mb-3">
                    <label class="text-xs font-bold text-slate-600 block mb-1">Amount (${neg.currencySymbol})</label>
                    <input type="number" name="amount" required class="w-full input-primary" placeholder="Enter your price"/>
                </div>
                <div class="mb-4">
                    <label class="text-xs font-bold text-slate-600 block mb-1">Message (optional)</label>
                    <textarea name="message" rows="2" class="w-full input-primary" placeholder="Add a note..."></textarea>
                </div>
                <button type="submit" class="w-full btn-primary">Submit Offer</button>
            </form>
        </div>
    </c:if>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="profile"/></jsp:include>
</body></html>
