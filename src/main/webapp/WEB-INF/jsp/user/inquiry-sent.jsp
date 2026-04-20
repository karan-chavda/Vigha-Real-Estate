<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - Sent Inquiries</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-5xl">
    <div class="flex items-center justify-between mb-6 animate-fade-in">
        <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white flex items-center gap-2">
            <span class="material-symbols-outlined text-primary text-2xl">send</span>Sent Inquiries
        </h1>
        <a href="${pageContext.request.contextPath}/user/inquiries/inbox" class="px-3 py-2 border border-slate-200 dark:border-slate-700 rounded-xl text-xs font-bold text-slate-600 hover:border-primary/50 flex items-center gap-1">
            <span class="material-symbols-outlined text-sm">inbox</span>Inbox
        </a>
    </div>

    <c:choose>
        <c:when test="${not empty inquiries}">
            <div class="space-y-3">
                <c:forEach var="inq" items="${inquiries}">
                    <div class="bg-white dark:bg-surface-dark rounded-2xl p-4 border border-slate-100 dark:border-slate-700 shadow-sm animate-slide-up">
                        <div class="flex items-start justify-between">
                            <div>
                                <p class="text-xs text-primary font-bold flex items-center gap-1"><span class="material-symbols-outlined text-[14px]">home</span>${inq.propertyName}</p>
                                <p class="text-sm text-slate-600 dark:text-slate-400 mt-2">${inq.message}</p>
                            </div>
                            <c:choose>
                                <c:when test="${inq.status == 'NEW'}"><span class="px-2 py-0.5 bg-amber-100 text-amber-700 text-[10px] font-bold rounded-full">Pending</span></c:when>
                                <c:when test="${inq.status == 'RESPONDED'}"><span class="px-2 py-0.5 bg-emerald-100 text-emerald-700 text-[10px] font-bold rounded-full">Responded</span></c:when>
                                <c:when test="${inq.status == 'CLOSED'}"><span class="px-2 py-0.5 bg-slate-100 text-slate-600 text-[10px] font-bold rounded-full">Closed</span></c:when>
                            </c:choose>
                        </div>
                        <p class="text-[10px] text-slate-400 mt-2"><fmt:formatDate value="${inq.createdAt}" pattern="MMM dd, yyyy h:mm a"/></p>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="text-center py-20 text-slate-400 animate-fade-in"><span class="material-symbols-outlined text-5xl">outgoing_mail</span><p class="mt-2 font-bold">No sent inquiries</p></div>
        </c:otherwise>
    </c:choose>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="profile"/></jsp:include>
</body></html>
