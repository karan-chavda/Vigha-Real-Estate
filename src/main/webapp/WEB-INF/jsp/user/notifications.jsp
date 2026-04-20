<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - Notifications</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-3xl">
    <div class="flex items-center justify-between mb-6 animate-fade-in">
        <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white flex items-center gap-2">
            <span class="material-symbols-outlined text-primary text-2xl">notifications</span> Notifications
        </h1>
        <c:if test="${unreadCount > 0}">
            <form method="post"><input type="hidden" name="_csrf" value="${_csrf}"/><button name="action" value="markAllRead" class="text-xs font-bold text-primary hover:underline">Mark all read</button></form>
        </c:if>
    </div>
    <c:choose>
        <c:when test="${not empty notifications}">
            <div class="space-y-2">
                <c:forEach var="n" items="${notifications}">
                    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border ${n.read ? 'border-slate-100 dark:border-slate-700' : 'border-primary/20 bg-primary/5'} p-4 flex items-start gap-3 animate-slide-up">
                        <div class="w-9 h-9 rounded-full ${n.read ? 'bg-slate-100 dark:bg-slate-800' : 'bg-primary/10'} flex items-center justify-center flex-shrink-0">
                            <span class="material-symbols-outlined ${n.read ? 'text-slate-400' : 'text-primary'} text-[18px]">${n.icon}</span>
                        </div>
                        <div class="flex-1 min-w-0">
                            <p class="text-sm font-bold ${n.read ? 'text-slate-600 dark:text-slate-400' : 'text-slate-800 dark:text-white'}">${n.title}</p>
                            <p class="text-xs text-slate-500 mt-0.5">${n.message}</p>
                            <p class="text-[11px] text-slate-400 mt-1"><fmt:formatDate value="${n.createdAt}" pattern="MMM dd, hh:mm a"/></p>
                        </div>
                        <c:if test="${not empty n.link}">
                            <a href="${pageContext.request.contextPath}${n.link}" class="text-primary hover:underline text-xs font-bold flex-shrink-0">View</a>
                        </c:if>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="flex flex-col items-center justify-center h-48 text-center">
                <div class="w-14 h-14 bg-slate-100 dark:bg-slate-800 rounded-2xl flex items-center justify-center mb-3">
                    <span class="material-symbols-outlined text-slate-400 text-3xl">notifications_off</span>
                </div>
                <p class="text-sm font-bold text-slate-700 dark:text-slate-300">No notifications</p>
                <p class="text-xs text-slate-500 mt-1">You're all caught up!</p>
            </div>
        </c:otherwise>
    </c:choose>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="profile"/></jsp:include>
</body></html>
