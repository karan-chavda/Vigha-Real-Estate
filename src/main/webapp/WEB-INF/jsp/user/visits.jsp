<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - Visit Schedule</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-5xl">
    <div class="flex items-center justify-between mb-6 animate-fade-in">
        <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white flex items-center gap-2">
            <span class="material-symbols-outlined text-primary text-2xl filled">event</span>Site Visits
            <c:if test="${pendingCount > 0}"><span class="bg-primary text-white text-xs font-bold rounded-full px-2 py-0.5">${pendingCount} pending</span></c:if>
        </h1>
    </div>

    <!-- Tabs: Incoming / My Visits -->
    <div class="flex gap-2 mb-4">
        <button onclick="showTab('incoming')" id="tab-incoming" class="px-4 py-2 text-sm font-bold rounded-xl bg-primary text-white">Incoming Requests</button>
        <button onclick="showTab('myvisits')" id="tab-myvisits" class="px-4 py-2 text-sm font-bold rounded-xl bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-400">My Visit Requests</button>
    </div>

    <!-- Incoming (as Owner) -->
    <div id="content-incoming">
        <c:choose>
            <c:when test="${not empty asOwner}">
                <div class="space-y-3">
                    <c:forEach var="v" items="${asOwner}">
                        <div class="bg-white dark:bg-surface-dark rounded-2xl p-4 border border-slate-100 dark:border-slate-700 shadow-sm animate-slide-up ${v.status == 'REQUESTED' ? 'border-l-4 border-l-amber-500' : ''}">
                            <div class="flex items-start justify-between">
                                <div>
                                    <h3 class="font-bold text-slate-800 dark:text-white">${v.visitorName}</h3>
                                    <p class="text-xs text-slate-500">${v.visitorEmail} • ${v.visitorPhone}</p>
                                    <p class="text-xs text-primary font-bold mt-1"><span class="material-symbols-outlined text-[14px] align-text-bottom">home</span> ${v.propertyName}</p>
                                </div>
                                <c:choose>
                                    <c:when test="${v.status == 'REQUESTED'}"><span class="px-2 py-0.5 bg-amber-100 text-amber-700 text-[10px] font-bold rounded-full">Pending</span></c:when>
                                    <c:when test="${v.status == 'CONFIRMED'}"><span class="px-2 py-0.5 bg-emerald-100 text-emerald-700 text-[10px] font-bold rounded-full">Confirmed</span></c:when>
                                    <c:when test="${v.status == 'COMPLETED'}"><span class="px-2 py-0.5 bg-blue-100 text-blue-700 text-[10px] font-bold rounded-full">Completed</span></c:when>
                                    <c:when test="${v.status == 'CANCELLED'}"><span class="px-2 py-0.5 bg-red-100 text-red-700 text-[10px] font-bold rounded-full">Cancelled</span></c:when>
                                </c:choose>
                            </div>
                            <div class="mt-3 flex items-center gap-4 text-sm">
                                <span class="flex items-center gap-1 text-slate-600 dark:text-slate-400"><span class="material-symbols-outlined text-lg">calendar_today</span><fmt:formatDate value="${v.visitDate}" pattern="MMM dd, yyyy"/></span>
                                <c:if test="${not empty v.visitTime}"><span class="flex items-center gap-1 text-slate-600 dark:text-slate-400"><span class="material-symbols-outlined text-lg">schedule</span>${v.visitTime}</span></c:if>
                            </div>
                            <c:if test="${not empty v.message}"><p class="text-sm text-slate-500 mt-2 bg-slate-50 dark:bg-background-dark p-3 rounded-xl">${v.message}</p></c:if>
                            <c:if test="${v.status == 'REQUESTED'}">
                                <div class="flex gap-2 mt-3">
                                    <form action="${pageContext.request.contextPath}/user/visits/update" method="post" class="inline">
                                        <input type="hidden" name="_csrf" value="${_csrf}"/><input type="hidden" name="visitId" value="${v.visitId}"/><input type="hidden" name="status" value="CONFIRMED"/>
                                        <button class="px-4 py-2 bg-emerald-600 text-white text-xs font-bold rounded-lg hover:bg-emerald-700 transition-all">Confirm</button>
                                    </form>
                                    <form action="${pageContext.request.contextPath}/user/visits/update" method="post" class="inline">
                                        <input type="hidden" name="_csrf" value="${_csrf}"/><input type="hidden" name="visitId" value="${v.visitId}"/><input type="hidden" name="status" value="CANCELLED"/>
                                        <button class="px-4 py-2 bg-red-50 text-red-600 text-xs font-bold rounded-lg hover:bg-red-100 transition-all">Decline</button>
                                    </form>
                                </div>
                            </c:if>
                            <c:if test="${v.status == 'CONFIRMED'}">
                                <form action="${pageContext.request.contextPath}/user/visits/update" method="post" class="mt-3">
                                    <input type="hidden" name="_csrf" value="${_csrf}"/><input type="hidden" name="visitId" value="${v.visitId}"/><input type="hidden" name="status" value="COMPLETED"/>
                                    <button class="px-4 py-2 bg-blue-600 text-white text-xs font-bold rounded-lg hover:bg-blue-700 transition-all">Mark Completed</button>
                                </form>
                            </c:if>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="text-center py-16 text-slate-400"><span class="material-symbols-outlined text-5xl">event_busy</span><p class="mt-2 font-bold">No incoming visit requests</p></div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- My Visits (as Visitor) -->
    <div id="content-myvisits" class="hidden">
        <c:choose>
            <c:when test="${not empty asVisitor}">
                <div class="space-y-3">
                    <c:forEach var="v" items="${asVisitor}">
                        <div class="bg-white dark:bg-surface-dark rounded-2xl p-4 border border-slate-100 dark:border-slate-700 shadow-sm animate-slide-up">
                            <div class="flex items-start justify-between">
                                <div>
                                    <h3 class="font-bold text-slate-800 dark:text-white">${v.propertyName}</h3>
                                    <p class="text-xs text-slate-500">Owner: ${v.ownerName}</p>
                                </div>
                                <c:choose>
                                    <c:when test="${v.status == 'REQUESTED'}"><span class="px-2 py-0.5 bg-amber-100 text-amber-700 text-[10px] font-bold rounded-full">Pending</span></c:when>
                                    <c:when test="${v.status == 'CONFIRMED'}"><span class="px-2 py-0.5 bg-emerald-100 text-emerald-700 text-[10px] font-bold rounded-full">Confirmed</span></c:when>
                                    <c:when test="${v.status == 'COMPLETED'}"><span class="px-2 py-0.5 bg-blue-100 text-blue-700 text-[10px] font-bold rounded-full">Completed</span></c:when>
                                    <c:when test="${v.status == 'CANCELLED'}"><span class="px-2 py-0.5 bg-red-100 text-red-700 text-[10px] font-bold rounded-full">Cancelled</span></c:when>
                                </c:choose>
                            </div>
                            <div class="mt-2 flex items-center gap-3 text-sm text-slate-600 dark:text-slate-400">
                                <span class="flex items-center gap-1"><span class="material-symbols-outlined text-lg">calendar_today</span><fmt:formatDate value="${v.visitDate}" pattern="MMM dd, yyyy"/></span>
                                <c:if test="${not empty v.visitTime}"><span class="flex items-center gap-1"><span class="material-symbols-outlined text-lg">schedule</span>${v.visitTime}</span></c:if>
                            </div>
                            <c:if test="${not empty v.ownerNotes}"><p class="text-xs text-slate-500 mt-2 bg-slate-50 dark:bg-background-dark p-2 rounded-lg">Owner note: ${v.ownerNotes}</p></c:if>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="text-center py-16 text-slate-400"><span class="material-symbols-outlined text-5xl">event_available</span><p class="mt-2 font-bold">No visit requests yet</p></div>
            </c:otherwise>
        </c:choose>
    </div>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="profile"/></jsp:include>
<script>
function showTab(tab) {
    document.getElementById('content-incoming').classList.add('hidden');
    document.getElementById('content-myvisits').classList.add('hidden');
    document.getElementById('tab-incoming').className = 'px-4 py-2 text-sm font-bold rounded-xl bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-400';
    document.getElementById('tab-myvisits').className = 'px-4 py-2 text-sm font-bold rounded-xl bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-400';
    document.getElementById('content-' + tab).classList.remove('hidden');
    document.getElementById('tab-' + tab).className = 'px-4 py-2 text-sm font-bold rounded-xl bg-primary text-white';
}
</script>
</body></html>
