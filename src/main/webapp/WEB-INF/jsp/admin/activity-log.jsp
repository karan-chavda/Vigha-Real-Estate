<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha Admin - Activity Log</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/admin-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-6xl">
    <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white mb-6 flex items-center gap-2">
        <span class="material-symbols-outlined text-primary text-2xl">history</span> Activity Log
        <span class="text-sm font-medium text-slate-500 ml-2">(${totalCount} entries)</span>
    </h1>

    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden">
        <div class="overflow-x-auto">
            <table class="w-full">
                <thead>
                    <tr class="bg-slate-50 dark:bg-slate-800/50">
                        <th class="px-4 py-3 text-left text-xs font-bold text-slate-500 uppercase tracking-wider">Time</th>
                        <th class="px-4 py-3 text-left text-xs font-bold text-slate-500 uppercase tracking-wider">User</th>
                        <th class="px-4 py-3 text-left text-xs font-bold text-slate-500 uppercase tracking-wider">Action</th>
                        <th class="px-4 py-3 text-left text-xs font-bold text-slate-500 uppercase tracking-wider">Description</th>
                        <th class="px-4 py-3 text-left text-xs font-bold text-slate-500 uppercase tracking-wider">IP</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-slate-100 dark:divide-slate-800">
                    <c:forEach var="log" items="${logs}">
                        <tr class="hover:bg-slate-50/50 dark:hover:bg-slate-800/30 transition-colors">
                            <td class="px-4 py-3 text-xs text-slate-500 whitespace-nowrap"><fmt:formatDate value="${log.createdAt}" pattern="MMM dd, hh:mm:ss a"/></td>
                            <td class="px-4 py-3 text-sm font-medium text-slate-700 dark:text-slate-300 whitespace-nowrap">${not empty log.userName ? log.userName : 'System'}</td>
                            <td class="px-4 py-3"><span class="text-xs font-bold px-2 py-1 rounded-lg bg-primary/10 text-primary">${log.action}</span></td>
                            <td class="px-4 py-3 text-sm text-slate-600 dark:text-slate-400 max-w-xs truncate">${log.description}</td>
                            <td class="px-4 py-3 text-xs text-slate-400 font-mono">${log.ipAddress}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <c:if test="${totalPages > 1}">
        <div class="flex items-center justify-center gap-2 mt-6">
            <c:if test="${currentPage > 1}"><a href="?page=${currentPage-1}" class="px-3 py-2 bg-white dark:bg-surface-dark border rounded-lg text-sm font-medium hover:bg-slate-50">Prev</a></c:if>
            <c:forEach begin="1" end="${totalPages}" var="pg">
                <a href="?page=${pg}" class="w-9 h-9 flex items-center justify-center rounded-lg text-sm font-bold ${pg == currentPage ? 'bg-primary text-white' : 'bg-white dark:bg-surface-dark border hover:bg-slate-50'}">${pg}</a>
            </c:forEach>
            <c:if test="${currentPage < totalPages}"><a href="?page=${currentPage+1}" class="px-3 py-2 bg-white dark:bg-surface-dark border rounded-lg text-sm font-medium hover:bg-slate-50">Next</a></c:if>
        </div>
    </c:if>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/admin-bottomnav.jsp"><jsp:param name="activeTab" value="activity"/></jsp:include>
</body></html>
