<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - Browse Properties</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-5xl">
    <div class="flex items-center justify-between mb-6 animate-fade-in">
        <div>
            <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white flex items-center gap-2">
                <span class="material-symbols-outlined text-primary text-2xl filled">explore</span>Browse Properties
            </h1>
            <p class="text-sm text-slate-500 mt-1">${totalCount} properties available</p>
        </div>
        <a href="${pageContext.request.contextPath}/user/search" class="btn-primary text-sm">
            <span class="material-symbols-outlined text-lg">tune</span> Search & Filter
        </a>
    </div>

    <c:choose>
        <c:when test="${not empty properties}">
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4 mb-6">
                <c:forEach var="p" items="${properties}">
                    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden card-hover animate-slide-up relative group">
                        <button onclick="toggleFav(${p.propertyId}, this)" class="absolute top-3 right-3 z-10 w-8 h-8 rounded-full bg-white/80 dark:bg-slate-800/80 backdrop-blur-sm flex items-center justify-center shadow-md hover:scale-110 transition-all">
                            <span class="material-symbols-outlined text-lg ${favoriteIds.contains(p.propertyId) ? 'filled text-red-500' : 'text-slate-400'}">favorite</span>
                        </button>
                        <a href="${pageContext.request.contextPath}/user/browse/view?id=${p.propertyId}">
                            <div class="h-40 bg-gradient-to-br from-slate-200 to-slate-300 dark:from-slate-700 dark:to-slate-600 relative flex items-center justify-center overflow-hidden">
                                <c:choose>
                                    <c:when test="${not empty p.imagePaths}"><img src="${pageContext.request.contextPath}/uploads/${p.imagePaths[0]}" class="w-full h-40 object-cover group-hover:scale-105 transition-transform duration-500" alt=""/></c:when>
                                    <c:otherwise><span class="material-symbols-outlined text-slate-400 text-5xl">landscape</span></c:otherwise>
                                </c:choose>
                                <span class="absolute top-2 left-2 bg-primary/90 text-white text-[10px] font-bold px-2.5 py-1 rounded-lg backdrop-blur-sm">${p.landTypeName}</span>
                                <span class="absolute bottom-2 right-2 bg-black/40 text-white text-[10px] font-medium px-2 py-0.5 rounded-lg backdrop-blur-sm flex items-center gap-1">
                                    <span class="material-symbols-outlined text-[12px]">visibility</span>${p.viewCount}
                                </span>
                            </div>
                            <div class="p-4">
                                <h3 class="font-bold text-slate-800 dark:text-white truncate">${p.propertyName}</h3>
                                <p class="text-xs text-slate-500 mt-1 flex items-center gap-1 truncate">
                                    <span class="material-symbols-outlined text-[14px]">location_on</span>
                                    ${p.locationDisplay}
                                </p>
                                <p class="text-base font-extrabold text-primary mt-2">${p.formattedPrice}
                                    <c:if test="${p.negotiable}"><span class="text-[10px] text-slate-400 font-normal">Negotiable</span></c:if>
                                </p>
                                <div class="flex items-center justify-between mt-2 pt-2 border-t border-slate-100 dark:border-slate-700">
                                    <div class="flex items-center gap-1.5">
                                        <div class="w-6 h-6 bg-primary/10 rounded-full flex items-center justify-center text-[9px] font-bold text-primary">${p.ownerInitials}</div>
                                        <span class="text-xs text-slate-500">${p.ownerName}</span>
                                    </div>
                                    <c:choose>
                                        <c:when test="${p.status == 'ACTIVE'}"><span class="status-badge status-active text-[10px]">Active</span></c:when>
                                        <c:when test="${p.status == 'SOLD'}"><span class="px-2.5 py-0.5 bg-blue-100 text-blue-700 text-[10px] font-bold rounded-full">Sold</span></c:when>
                                        <c:otherwise><span class="px-2.5 py-0.5 bg-amber-100 text-amber-700 text-[10px] font-bold rounded-full">${p.status}</span></c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </a>
                    </div>
                </c:forEach>
            </div>
            <c:if test="${totalPages > 1}">
                <div class="flex items-center justify-center gap-2">
                    <c:if test="${currentPage > 1}"><a href="?page=${currentPage-1}" class="px-3 py-2 bg-white dark:bg-surface-dark border border-slate-200 dark:border-slate-700 rounded-lg text-sm font-medium hover:bg-slate-50 flex items-center gap-1"><span class="material-symbols-outlined text-sm">chevron_left</span>Prev</a></c:if>
                    <c:forEach begin="1" end="${totalPages}" var="pg">
                        <a href="?page=${pg}" class="w-9 h-9 flex items-center justify-center rounded-lg text-sm font-bold ${pg == currentPage ? 'bg-primary text-white shadow-md' : 'bg-white dark:bg-surface-dark border border-slate-200 dark:border-slate-700 hover:bg-slate-50'}">${pg}</a>
                    </c:forEach>
                    <c:if test="${currentPage < totalPages}"><a href="?page=${currentPage+1}" class="px-3 py-2 bg-white dark:bg-surface-dark border border-slate-200 dark:border-slate-700 rounded-lg text-sm font-medium hover:bg-slate-50 flex items-center gap-1">Next<span class="material-symbols-outlined text-sm">chevron_right</span></a></c:if>
                </div>
            </c:if>
        </c:when>
        <c:otherwise>
            <div class="flex flex-col items-center justify-center py-20 text-center">
                <div class="w-20 h-20 bg-slate-100 dark:bg-slate-800 rounded-3xl flex items-center justify-center mb-4">
                    <span class="material-symbols-outlined text-slate-300 text-5xl">real_estate_agent</span>
                </div>
                <h3 class="text-lg font-bold text-slate-700 dark:text-slate-300">No properties listed yet</h3>
                <p class="text-sm text-slate-500 mt-1">Be the first to list a property!</p>
                <a href="${pageContext.request.contextPath}/user/sell/step1" class="mt-4 btn-primary text-sm"><span class="material-symbols-outlined text-lg">add_home</span>List Property</a>
            </div>
        </c:otherwise>
    </c:choose>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="browse"/></jsp:include>
<script>
function toggleFav(propId, btn) {
    var icon = btn.querySelector('.material-symbols-outlined');
    var isFav = icon.classList.contains('filled');
    fetch('${pageContext.request.contextPath}/user/favorite', {
        method: 'POST', headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: 'propertyId=' + propId + '&action=' + (isFav ? 'remove' : 'add')
    }).then(function(r){return r.json()}).then(function(d){
        if (d.favorited) { icon.classList.add('filled','text-red-500'); icon.classList.remove('text-slate-400'); showToast('Added to favorites','success'); }
        else { icon.classList.remove('filled','text-red-500'); icon.classList.add('text-slate-400'); showToast('Removed from favorites','info'); }
    });
}
</script>
</body></html>
