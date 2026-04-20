<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - Negotiations</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-5xl">
    <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white flex items-center gap-2 mb-6 animate-fade-in">
        <span class="material-symbols-outlined text-primary text-2xl filled">handshake</span>Price Negotiations
    </h1>

    <c:choose>
        <c:when test="${not empty negotiations}">
            <div class="space-y-3">
                <c:forEach var="n" items="${negotiations}">
                    <a href="${pageContext.request.contextPath}/user/negotiations/view?id=${n.negotiationId}" class="block bg-white dark:bg-surface-dark rounded-2xl p-4 border border-slate-100 dark:border-slate-700 shadow-sm card-hover animate-slide-up">
                        <div class="flex items-start justify-between">
                            <div>
                                <h3 class="font-bold text-slate-800 dark:text-white">${n.propertyName}</h3>
                                <p class="text-xs text-slate-500 mt-1">
                                    <c:choose>
                                        <c:when test="${n.buyerId == user.getUserId()}">Seller: ${n.sellerName}</c:when>
                                        <c:otherwise>Buyer: ${n.buyerName}</c:otherwise>
                                    </c:choose>
                                </p>
                            </div>
                            <c:choose>
                                <c:when test="${n.status == 'OPEN'}"><span class="px-2 py-0.5 bg-amber-100 text-amber-700 text-[10px] font-bold rounded-full">Negotiating</span></c:when>
                                <c:when test="${n.status == 'ACCEPTED'}"><span class="px-2 py-0.5 bg-emerald-100 text-emerald-700 text-[10px] font-bold rounded-full">Accepted</span></c:when>
                                <c:when test="${n.status == 'REJECTED'}"><span class="px-2 py-0.5 bg-red-100 text-red-700 text-[10px] font-bold rounded-full">Rejected</span></c:when>
                            </c:choose>
                        </div>
                        <c:if test="${not empty n.offers}">
                            <div class="mt-2 flex items-center gap-3">
                                <span class="text-lg font-extrabold text-primary">${n.currencySymbol}<fmt:formatNumber value="${n.offers[n.offers.size()-1].amount}" pattern="#,##,##0"/></span>
                                <span class="text-xs text-slate-500">${n.offers.size()} offer(s) • Latest by ${n.offers[n.offers.size()-1].offeredByName}</span>
                            </div>
                        </c:if>
                    </a>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="text-center py-20 text-slate-400 animate-fade-in"><span class="material-symbols-outlined text-5xl">currency_exchange</span><p class="mt-2 font-bold">No negotiations yet</p><p class="text-sm mt-1">Start a negotiation from any property listing</p></div>
        </c:otherwise>
    </c:choose>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="profile"/></jsp:include>
</body></html>
