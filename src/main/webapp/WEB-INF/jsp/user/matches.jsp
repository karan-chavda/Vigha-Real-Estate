<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - Matches</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-5xl">
    <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white mb-4 flex items-center gap-2 animate-fade-in">
        <span class="material-symbols-outlined text-primary text-2xl filled">handshake</span> Matches
    </h1>

    <!-- Tabs -->
    <div class="flex gap-2 mb-6 animate-fade-in">
        <a href="?tab=buyer" class="px-4 py-2 rounded-xl text-sm font-bold transition-all ${activeTab == 'buyer' ? 'bg-primary text-white shadow-md' : 'bg-white dark:bg-surface-dark text-slate-600 dark:text-slate-400 border border-slate-200 dark:border-slate-700 hover:bg-slate-50'}">
            Properties For Me
        </a>
        <a href="?tab=seller" class="px-4 py-2 rounded-xl text-sm font-bold transition-all ${activeTab == 'seller' ? 'bg-primary text-white shadow-md' : 'bg-white dark:bg-surface-dark text-slate-600 dark:text-slate-400 border border-slate-200 dark:border-slate-700 hover:bg-slate-50'}">
            Interested Buyers
        </a>
    </div>

    <c:if test="${activeTab == 'buyer'}">
        <c:choose>
            <c:when test="${not empty buyerMatches}">
                <div class="space-y-4">
                    <c:forEach var="m" items="${buyerMatches}">
                        <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-5 flex items-start gap-4 animate-slide-up card-hover">
                            <!-- Match Score Ring -->
                            <div class="match-ring flex-shrink-0" style="background: conic-gradient(#0f766e ${m.scorePercent}%, #e2e8f0 ${m.scorePercent}%)">
                                <span class="text-primary font-extrabold">${m.scorePercent}%</span>
                            </div>
                            <div class="flex-1 min-w-0">
                                <h3 class="font-bold text-slate-800 dark:text-white">${m.propertyName}</h3>
                                <p class="text-xs text-slate-500 mt-0.5">${m.landTypeName} &bull; ${m.locationDisplay}</p>
                                <p class="text-xs text-slate-500 mt-0.5">by ${m.ownerName}</p>
                                <c:if test="${m.totalPrice > 0}">
                                    <p class="text-sm font-extrabold text-primary mt-1">${m.formattedPrice}</p>
                                </c:if>
                                <div class="flex items-center gap-2 mt-3">
                                    <c:choose>
                                        <c:when test="${m.buyerStatus == 'NEW'}">
                                            <form method="post" class="inline"><input type="hidden" name="_csrf" value="${_csrf}"/><input type="hidden" name="matchId" value="${m.matchId}"/><input type="hidden" name="tab" value="buyer"/>
                                                <button name="action" value="interested" class="px-3 py-1.5 bg-primary text-white text-xs font-bold rounded-lg hover:bg-primary-dark transition-all">Interested</button>
                                            </form>
                                            <form method="post" class="inline"><input type="hidden" name="_csrf" value="${_csrf}"/><input type="hidden" name="matchId" value="${m.matchId}"/><input type="hidden" name="tab" value="buyer"/>
                                                <button name="action" value="reject" class="px-3 py-1.5 bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-400 text-xs font-bold rounded-lg hover:bg-slate-200 transition-all">Not Interested</button>
                                            </form>
                                        </c:when>
                                        <c:when test="${m.buyerStatus == 'INTERESTED'}">
                                            <span class="text-xs font-bold text-primary bg-primary/10 px-3 py-1 rounded-lg flex items-center gap-1"><span class="material-symbols-outlined text-[14px] filled">favorite</span> Interest Sent</span>
                                        </c:when>
                                        <c:when test="${m.buyerStatus == 'REJECTED'}">
                                            <span class="text-xs font-bold text-slate-400 bg-slate-100 px-3 py-1 rounded-lg">Rejected</span>
                                        </c:when>
                                    </c:choose>
                                    <a href="${pageContext.request.contextPath}/user/browse/view?id=${m.propertyId}" class="px-3 py-1.5 bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-400 text-xs font-bold rounded-lg hover:bg-slate-200 transition-all flex items-center gap-1">
                                        <span class="material-symbols-outlined text-[14px]">visibility</span> View
                                    </a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="flex flex-col items-center justify-center h-48 text-center">
                    <div class="w-14 h-14 bg-slate-100 dark:bg-slate-800 rounded-2xl flex items-center justify-center mb-3">
                        <span class="material-symbols-outlined text-slate-400 text-3xl">search</span>
                    </div>
                    <p class="text-sm font-bold text-slate-700 dark:text-slate-300">No matches yet</p>
                    <p class="text-xs text-slate-500 mt-1">Submit a buy requirement to find matching properties</p>
                    <a href="${pageContext.request.contextPath}/user/buy/step1" class="mt-3 text-primary font-bold text-xs hover:underline">Create Buy Request</a>
                </div>
            </c:otherwise>
        </c:choose>
    </c:if>

    <c:if test="${activeTab == 'seller'}">
        <c:choose>
            <c:when test="${not empty sellerMatches}">
                <div class="space-y-4">
                    <c:forEach var="m" items="${sellerMatches}">
                        <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-5 flex items-start gap-4 animate-slide-up card-hover">
                            <div class="match-ring flex-shrink-0" style="background: conic-gradient(#f59e0b ${m.scorePercent}%, #e2e8f0 ${m.scorePercent}%)">
                                <span class="text-accent font-extrabold">${m.scorePercent}%</span>
                            </div>
                            <div class="flex-1 min-w-0">
                                <h3 class="font-bold text-slate-800 dark:text-white">${m.buyerName} is interested</h3>
                                <p class="text-xs text-slate-500 mt-0.5">in your property: ${m.propertyName}</p>
                                <div class="flex items-center gap-2 mt-3">
                                    <c:if test="${m.sellerStatus == 'NEW'}">
                                        <form method="post" class="inline"><input type="hidden" name="_csrf" value="${_csrf}"/><input type="hidden" name="matchId" value="${m.matchId}"/><input type="hidden" name="tab" value="seller"/>
                                            <button name="action" value="accept" class="px-3 py-1.5 bg-emerald-600 text-white text-xs font-bold rounded-lg hover:bg-emerald-700 transition-all">Accept</button>
                                        </form>
                                        <form method="post" class="inline"><input type="hidden" name="_csrf" value="${_csrf}"/><input type="hidden" name="matchId" value="${m.matchId}"/><input type="hidden" name="tab" value="seller"/>
                                            <button name="action" value="sellerReject" class="px-3 py-1.5 bg-slate-100 text-slate-600 text-xs font-bold rounded-lg hover:bg-slate-200 transition-all">Decline</button>
                                        </form>
                                    </c:if>
                                    <c:if test="${m.sellerStatus == 'ACCEPTED'}">
                                        <span class="text-xs font-bold text-emerald-600 bg-emerald-50 px-3 py-1 rounded-lg flex items-center gap-1"><span class="material-symbols-outlined text-[14px] filled">check_circle</span> Accepted</span>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="flex flex-col items-center justify-center h-48 text-center">
                    <div class="w-14 h-14 bg-slate-100 dark:bg-slate-800 rounded-2xl flex items-center justify-center mb-3">
                        <span class="material-symbols-outlined text-slate-400 text-3xl">people</span>
                    </div>
                    <p class="text-sm font-bold text-slate-700 dark:text-slate-300">No interested buyers yet</p>
                    <p class="text-xs text-slate-500 mt-1">When someone expresses interest in your property, they'll appear here</p>
                </div>
            </c:otherwise>
        </c:choose>
    </c:if>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="matches"/></jsp:include>
</body></html>
