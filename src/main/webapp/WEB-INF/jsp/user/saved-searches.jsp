<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - Saved Searches</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-5xl">
    <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white flex items-center gap-2 mb-6 animate-fade-in">
        <span class="material-symbols-outlined text-primary text-2xl filled">bookmark</span>Saved Searches
    </h1>
    <p class="text-sm text-slate-500 mb-4">Get notified when new properties match your search criteria.</p>

    <c:if test="${not empty sessionScope.flash}">
        <div class="mb-4 p-3 bg-primary/10 border border-primary/20 rounded-xl text-sm font-medium text-primary flex items-center gap-2">
            <span class="material-symbols-outlined text-lg">check_circle</span>${sessionScope.flash}
        </div>
        <c:remove var="flash" scope="session"/>
    </c:if>

    <c:choose>
        <c:when test="${not empty savedSearches}">
            <div class="space-y-3">
                <c:forEach var="s" items="${savedSearches}">
                    <div class="bg-white dark:bg-surface-dark rounded-2xl p-4 border border-slate-100 dark:border-slate-700 shadow-sm animate-slide-up">
                        <div class="flex items-start justify-between">
                            <div>
                                <h3 class="font-bold text-slate-800 dark:text-white">${not empty s.searchName ? s.searchName : 'Unnamed Search'}</h3>
                                <div class="flex flex-wrap gap-2 mt-2">
                                    <c:if test="${not empty s.keyword}"><span class="px-2 py-0.5 bg-primary/10 text-primary text-xs font-bold rounded-full">"${s.keyword}"</span></c:if>
                                    <c:if test="${not empty s.landTypeName}"><span class="px-2 py-0.5 bg-blue-100 text-blue-700 text-xs font-bold rounded-full">${s.landTypeName}</span></c:if>
                                    <c:if test="${not empty s.districtName}"><span class="px-2 py-0.5 bg-violet-100 text-violet-700 text-xs font-bold rounded-full">${s.districtName}</span></c:if>
                                    <c:if test="${s.minPrice != null}"><span class="px-2 py-0.5 bg-emerald-100 text-emerald-700 text-xs font-bold rounded-full">Min: <fmt:formatNumber value="${s.minPrice}" pattern="#,##,##0"/></span></c:if>
                                    <c:if test="${s.maxPrice != null}"><span class="px-2 py-0.5 bg-amber-100 text-amber-700 text-xs font-bold rounded-full">Max: <fmt:formatNumber value="${s.maxPrice}" pattern="#,##,##0"/></span></c:if>
                                </div>
                            </div>
                            <div class="flex items-center gap-2">
                                <form action="${pageContext.request.contextPath}/user/saved-searches/toggle" method="post">
                                    <input type="hidden" name="_csrf" value="${_csrf}"/>
                                    <input type="hidden" name="searchId" value="${s.searchId}"/>
                                    <button class="px-3 py-1.5 text-xs font-bold rounded-lg ${s.active ? 'bg-emerald-100 text-emerald-700' : 'bg-slate-100 text-slate-500'}">${s.active ? 'Active' : 'Paused'}</button>
                                </form>
                                <form action="${pageContext.request.contextPath}/user/saved-searches/delete" method="post">
                                    <input type="hidden" name="_csrf" value="${_csrf}"/>
                                    <input type="hidden" name="searchId" value="${s.searchId}"/>
                                    <button class="px-2 py-1.5 text-red-400 hover:text-red-600"><span class="material-symbols-outlined text-lg">delete</span></button>
                                </form>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="text-center py-20 text-slate-400 animate-fade-in"><span class="material-symbols-outlined text-5xl">saved_search</span><p class="mt-2 font-bold">No saved searches</p><p class="text-sm mt-1">Use the "Save Search" button on search results to create one</p></div>
        </c:otherwise>
    </c:choose>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="browse"/></jsp:include>
</body></html>
