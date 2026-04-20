<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - My Favorites</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-5xl">
    <div class="flex items-center justify-between mb-6 animate-fade-in">
        <div>
            <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white flex items-center gap-2">
                <span class="material-symbols-outlined text-red-500 text-2xl filled">favorite</span>My Favorites
            </h1>
            <p class="text-sm text-slate-500 mt-1">${favoriteIds.size()} saved properties</p>
        </div>
        <a href="${pageContext.request.contextPath}/user/export/favorites" class="px-3 py-2 bg-white dark:bg-surface-dark border border-slate-200 dark:border-slate-700 rounded-xl text-xs font-bold text-slate-600 hover:border-primary/50 flex items-center gap-1">
            <span class="material-symbols-outlined text-sm">download</span>Export CSV
        </a>
    </div>

    <c:choose>
        <c:when test="${not empty properties}">
            <div class="grid gap-4 md:grid-cols-2">
                <c:forEach var="p" items="${properties}">
                    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden card-hover animate-slide-up" id="fav-${p.propertyId}">
                        <a href="${pageContext.request.contextPath}/user/browse/view?id=${p.propertyId}">
                            <div class="h-40 bg-gradient-to-br from-slate-200 to-slate-300 dark:from-slate-700 dark:to-slate-600 relative overflow-hidden">
                                <c:if test="${not empty p.imagePaths}"><img src="${pageContext.request.contextPath}/uploads/${p.imagePaths[0]}" class="w-full h-full object-cover" alt=""/></c:if>
                                <span class="absolute top-3 left-3 status-badge status-active text-[10px]">${p.status}</span>
                            </div>
                        </a>
                        <div class="p-4">
                            <h3 class="font-bold text-slate-800 dark:text-white truncate">${p.propertyName}</h3>
                            <p class="text-xs text-slate-500 mt-1 flex items-center gap-1">
                                <span class="material-symbols-outlined text-[14px]">location_on</span>${p.locationDisplay}
                            </p>
                            <p class="text-lg font-extrabold text-primary mt-2">${p.formattedPrice}</p>
                            <div class="flex items-center justify-between mt-3">
                                <span class="text-xs text-slate-500">${p.landTypeName}</span>
                                <button onclick="removeFavorite(${p.propertyId})" class="text-red-500 hover:text-red-700 transition-colors flex items-center gap-1 text-xs font-bold">
                                    <span class="material-symbols-outlined text-lg filled">favorite</span>Remove
                                </button>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="flex flex-col items-center justify-center py-20 text-center animate-fade-in">
                <div class="w-20 h-20 bg-slate-100 dark:bg-slate-800 rounded-3xl flex items-center justify-center mb-4">
                    <span class="material-symbols-outlined text-slate-300 text-5xl">favorite_border</span>
                </div>
                <h3 class="text-lg font-bold text-slate-700 dark:text-slate-300">No favorites yet</h3>
                <p class="text-sm text-slate-500 mt-1">Browse properties and tap the heart to save them</p>
                <a href="${pageContext.request.contextPath}/user/browse" class="mt-4 btn-primary text-sm"><span class="material-symbols-outlined text-lg">search</span>Browse Properties</a>
            </div>
        </c:otherwise>
    </c:choose>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="browse"/></jsp:include>
<script>
function removeFavorite(propertyId) {
    fetch('${pageContext.request.contextPath}/user/favorite', {
        method: 'POST',
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: 'propertyId=' + propertyId + '&action=remove'
    }).then(function(r){return r.json()}).then(function(d){
        if(d.success) { document.getElementById('fav-' + propertyId).remove(); showToast('Removed from favorites'); }
    });
}
</script>
</body></html>
