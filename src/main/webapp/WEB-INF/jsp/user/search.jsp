<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - Search Properties</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-5xl">

    <!-- Hero Search Bar -->
    <div class="relative mb-6 animate-fade-in">
        <div class="bg-gradient-to-br from-primary via-primary-dark to-teal-900 rounded-2xl p-6 md:p-8 relative overflow-hidden">
            <div class="absolute top-0 right-0 -mr-16 -mt-16 w-48 h-48 bg-white opacity-5 rounded-full blur-3xl"></div>
            <div class="absolute bottom-0 left-0 -ml-8 -mb-8 w-32 h-32 bg-accent opacity-5 rounded-full blur-2xl"></div>
            <div class="relative z-10">
                <h1 class="text-xl md:text-2xl font-extrabold text-white mb-1">Find Your Dream Property</h1>
                <p class="text-white/60 text-sm mb-4">Search across all listed properties</p>
                <form action="${pageContext.request.contextPath}/user/search" method="get" id="searchForm">
                    <!-- Keep current filters in hidden fields -->
                    <input type="hidden" name="landType" value="${selectedLandType}" id="hLandType"/>
                    <input type="hidden" name="district" value="${selectedDistrict}" id="hDistrict"/>
                    <input type="hidden" name="minPrice" value="${minPrice}" id="hMinPrice"/>
                    <input type="hidden" name="maxPrice" value="${maxPrice}" id="hMaxPrice"/>
                    <input type="hidden" name="sort" value="${sortBy}" id="hSort"/>

                    <div class="flex gap-2">
                        <div class="flex-1 relative">
                            <span class="absolute inset-y-0 left-0 pl-4 flex items-center"><span class="material-symbols-outlined text-slate-400 text-xl">search</span></span>
                            <input name="q" value="${keyword}" class="w-full py-3.5 pl-12 pr-4 bg-white dark:bg-slate-800 rounded-xl text-sm font-medium text-slate-800 dark:text-white placeholder-slate-400 outline-none shadow-lg shadow-black/10 focus:ring-2 focus:ring-white/30 transition-all" placeholder="Search by name, location, land type..." autofocus autocomplete="off" />
                        </div>
                        <button type="submit" class="px-6 py-3.5 bg-accent hover:bg-amber-500 text-slate-900 font-extrabold rounded-xl shadow-lg shadow-accent/20 flex items-center gap-2 transition-all hover:shadow-xl text-sm">
                            <span class="material-symbols-outlined text-lg">search</span>
                            <span class="hidden md:inline">Search</span>
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Filters + Sort Bar -->
    <div class="flex items-center justify-between mb-4 animate-fade-in" style="animation-delay:0.1s">
        <div class="flex items-center gap-2">
            <button onclick="toggleFilters()" id="filterToggle" class="flex items-center gap-1.5 px-4 py-2 bg-white dark:bg-surface-dark border border-slate-200 dark:border-slate-700 rounded-xl text-sm font-bold text-slate-700 dark:text-slate-300 hover:border-primary/50 transition-all shadow-sm">
                <span class="material-symbols-outlined text-lg text-primary">tune</span>
                Filters
                <c:if test="${selectedLandType > 0 || selectedDistrict > 0 || minPrice != null || maxPrice != null}">
                    <span class="w-5 h-5 bg-primary text-white rounded-full text-[10px] font-bold flex items-center justify-center">
                        ${(selectedLandType > 0 ? 1 : 0) + (selectedDistrict > 0 ? 1 : 0) + (minPrice != null ? 1 : 0) + (maxPrice != null ? 1 : 0)}
                    </span>
                </c:if>
            </button>
            <c:if test="${keyword != null || selectedLandType > 0 || selectedDistrict > 0}">
                <a href="${pageContext.request.contextPath}/user/search" class="text-xs font-bold text-red-500 hover:underline flex items-center gap-1">
                    <span class="material-symbols-outlined text-sm">close</span>Clear All
                </a>
            </c:if>
        </div>
        <div class="flex items-center gap-2">
            <select id="sortSelect" class="text-sm bg-white dark:bg-surface-dark border border-slate-200 dark:border-slate-700 rounded-xl px-3 py-2 font-medium text-slate-700 dark:text-slate-300 outline-none cursor-pointer" onchange="applySort()">
                <option value="newest" ${sortBy == 'newest' ? 'selected' : ''}>Newest First</option>
                <option value="oldest" ${sortBy == 'oldest' ? 'selected' : ''}>Oldest First</option>
                <option value="price_asc" ${sortBy == 'price_asc' ? 'selected' : ''}>Price: Low → High</option>
                <option value="price_desc" ${sortBy == 'price_desc' ? 'selected' : ''}>Price: High → Low</option>
                <option value="popular" ${sortBy == 'popular' ? 'selected' : ''}>Most Popular</option>
                <option value="area_asc" ${sortBy == 'area_asc' ? 'selected' : ''}>Area: Small → Large</option>
                <option value="area_desc" ${sortBy == 'area_desc' ? 'selected' : ''}>Area: Large → Small</option>
            </select>
            <c:if test="${keyword != null}">
                <span class="text-sm text-slate-500">${totalCount} result${totalCount != 1 ? 's' : ''}</span>
            </c:if>
        </div>
    </div>

    <!-- Collapsible Filters Panel -->
    <div id="filterPanel" class="mb-6 hidden animate-slide-up">
        <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-lg border border-slate-100 dark:border-slate-700 p-5">
            <div class="grid grid-cols-2 md:grid-cols-4 gap-4">
                <div>
                    <label class="block text-[10px] font-bold text-slate-500 uppercase tracking-wider mb-1.5">Land Type</label>
                    <select id="filterLandType" class="w-full input-field text-sm py-2.5">
                        <option value="0">All Types</option>
                        <c:forEach var="lt" items="${landTypes}">
                            <option value="${lt.itemId}" ${lt.itemId == selectedLandType ? 'selected' : ''}>${lt.name}</option>
                        </c:forEach>
                    </select>
                </div>
                <div>
                    <label class="block text-[10px] font-bold text-slate-500 uppercase tracking-wider mb-1.5">District</label>
                    <select id="filterDistrict" class="w-full input-field text-sm py-2.5">
                        <option value="0">All Districts</option>
                        <c:forEach var="d" items="${districts}">
                            <option value="${d.itemId}" ${d.itemId == selectedDistrict ? 'selected' : ''}>${d.name}</option>
                        </c:forEach>
                    </select>
                </div>
                <div>
                    <label class="block text-[10px] font-bold text-slate-500 uppercase tracking-wider mb-1.5">Min Price (₹)</label>
                    <input id="filterMinPrice" type="number" class="w-full input-field text-sm py-2.5" placeholder="No min" value="${minPrice != null ? minPrice : ''}"/>
                </div>
                <div>
                    <label class="block text-[10px] font-bold text-slate-500 uppercase tracking-wider mb-1.5">Max Price (₹)</label>
                    <input id="filterMaxPrice" type="number" class="w-full input-field text-sm py-2.5" placeholder="No max" value="${maxPrice != null ? maxPrice : ''}"/>
                </div>
            </div>
            <div class="flex items-center justify-end mt-4 gap-2">
                <button onclick="clearFilters()" class="px-4 py-2 text-sm font-bold text-slate-500 hover:text-slate-700 transition-colors">Reset</button>
                <button onclick="applyFilters()" class="px-5 py-2 bg-primary text-white text-sm font-bold rounded-xl hover:bg-primary-dark transition-all shadow-sm">Apply Filters</button>
            </div>
        </div>
    </div>

    <!-- Active Filter Chips -->
    <c:if test="${selectedLandType > 0 || selectedDistrict > 0 || minPrice != null || maxPrice != null}">
    <div class="flex flex-wrap gap-2 mb-4 animate-fade-in">
        <c:if test="${selectedLandType > 0}">
            <c:forEach var="lt" items="${landTypes}"><c:if test="${lt.itemId == selectedLandType}">
                <span class="inline-flex items-center gap-1 px-3 py-1 bg-primary/10 text-primary rounded-lg text-xs font-bold">${lt.name}
                    <a href="javascript:removeFilter('landType')" class="hover:text-red-500"><span class="material-symbols-outlined text-sm">close</span></a>
                </span>
            </c:if></c:forEach>
        </c:if>
        <c:if test="${selectedDistrict > 0}">
            <c:forEach var="d" items="${districts}"><c:if test="${d.itemId == selectedDistrict}">
                <span class="inline-flex items-center gap-1 px-3 py-1 bg-primary/10 text-primary rounded-lg text-xs font-bold">${d.name}
                    <a href="javascript:removeFilter('district')" class="hover:text-red-500"><span class="material-symbols-outlined text-sm">close</span></a>
                </span>
            </c:if></c:forEach>
        </c:if>
        <c:if test="${minPrice != null}">
            <span class="inline-flex items-center gap-1 px-3 py-1 bg-accent/10 text-amber-700 rounded-lg text-xs font-bold">Min ₹<fmt:formatNumber value="${minPrice}" pattern="#,##0"/>
                <a href="javascript:removeFilter('minPrice')" class="hover:text-red-500"><span class="material-symbols-outlined text-sm">close</span></a>
            </span>
        </c:if>
        <c:if test="${maxPrice != null}">
            <span class="inline-flex items-center gap-1 px-3 py-1 bg-accent/10 text-amber-700 rounded-lg text-xs font-bold">Max ₹<fmt:formatNumber value="${maxPrice}" pattern="#,##0"/>
                <a href="javascript:removeFilter('maxPrice')" class="hover:text-red-500"><span class="material-symbols-outlined text-sm">close</span></a>
            </span>
        </c:if>
    </div>
    </c:if>

    <!-- Results Grid -->
    <c:choose>
        <c:when test="${not empty results}">
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4 mb-6">
                <c:forEach var="p" items="${results}">
                    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden card-hover animate-slide-up relative group">
                        <!-- Favorite Button -->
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
                                <span class="absolute bottom-2 right-2 bg-black/40 backdrop-blur-sm text-white text-[10px] font-medium px-2 py-0.5 rounded-lg flex items-center gap-1">
                                    <span class="material-symbols-outlined text-[12px]">visibility</span>${p.viewCount}
                                </span>
                            </div>
                            <div class="p-4">
                                <h3 class="font-bold text-slate-800 dark:text-white truncate">${p.propertyName}</h3>
                                <p class="text-xs text-slate-500 mt-1 flex items-center gap-1">
                                    <span class="material-symbols-outlined text-[14px]">location_on</span>
                                    ${not empty p.villageName ? p.villageName : ''}<c:if test="${not empty p.districtName}">, ${p.districtName}</c:if>
                                </p>
                                <!-- Price Display -->
                                <c:if test="${not empty p.areas && p.areas[0].totalPrice > 0}">
                                    <p class="text-base font-extrabold text-primary mt-2">₹<fmt:formatNumber value="${p.areas[0].totalPrice}" pattern="#,##,##0"/></p>
                                </c:if>
                                <div class="flex items-center justify-between mt-2 pt-2 border-t border-slate-100 dark:border-slate-700">
                                    <div class="flex items-center gap-1.5">
                                        <div class="w-6 h-6 bg-primary/10 rounded-full flex items-center justify-center text-[9px] font-bold text-primary">${p.ownerInitials}</div>
                                        <span class="text-xs text-slate-500">${p.ownerName}</span>
                                    </div>
                                </div>
                            </div>
                        </a>
                    </div>
                </c:forEach>
            </div>

            <!-- Pagination -->
            <c:if test="${totalPages > 1}">
                <div class="flex items-center justify-center gap-2">
                    <c:if test="${currentPage > 1}">
                        <a href="?q=${keyword}&sort=${sortBy}&landType=${selectedLandType}&district=${selectedDistrict}&minPrice=${minPrice != null ? minPrice : ''}&maxPrice=${maxPrice != null ? maxPrice : ''}&page=${currentPage-1}" class="px-3 py-2 bg-white dark:bg-surface-dark border border-slate-200 dark:border-slate-700 rounded-lg text-sm font-medium hover:bg-slate-50 transition-colors flex items-center gap-1">
                            <span class="material-symbols-outlined text-sm">chevron_left</span>Prev
                        </a>
                    </c:if>
                    <c:forEach begin="1" end="${totalPages}" var="pg">
                        <a href="?q=${keyword}&sort=${sortBy}&landType=${selectedLandType}&district=${selectedDistrict}&minPrice=${minPrice != null ? minPrice : ''}&maxPrice=${maxPrice != null ? maxPrice : ''}&page=${pg}" class="w-9 h-9 flex items-center justify-center rounded-lg text-sm font-bold ${pg == currentPage ? 'bg-primary text-white shadow-md' : 'bg-white dark:bg-surface-dark border border-slate-200 dark:border-slate-700 hover:bg-slate-50'} transition-colors">${pg}</a>
                    </c:forEach>
                    <c:if test="${currentPage < totalPages}">
                        <a href="?q=${keyword}&sort=${sortBy}&landType=${selectedLandType}&district=${selectedDistrict}&minPrice=${minPrice != null ? minPrice : ''}&maxPrice=${maxPrice != null ? maxPrice : ''}&page=${currentPage+1}" class="px-3 py-2 bg-white dark:bg-surface-dark border border-slate-200 dark:border-slate-700 rounded-lg text-sm font-medium hover:bg-slate-50 transition-colors flex items-center gap-1">
                            Next<span class="material-symbols-outlined text-sm">chevron_right</span>
                        </a>
                    </c:if>
                </div>
            </c:if>
        </c:when>
        <c:otherwise>
            <div class="flex flex-col items-center justify-center py-20 text-center animate-fade-in">
                <div class="w-20 h-20 bg-slate-100 dark:bg-slate-800 rounded-3xl flex items-center justify-center mb-4">
                    <span class="material-symbols-outlined text-slate-300 dark:text-slate-600 text-5xl">search_off</span>
                </div>
                <h3 class="text-lg font-bold text-slate-700 dark:text-slate-300">No properties found</h3>
                <p class="text-sm text-slate-500 mt-1 max-w-xs">Try adjusting your search or filters to find what you're looking for</p>
                <a href="${pageContext.request.contextPath}/user/search" class="mt-4 btn-primary text-sm"><span class="material-symbols-outlined text-lg">refresh</span>Reset Search</a>
            </div>
        </c:otherwise>
    </c:choose>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="browse"/></jsp:include>
<script>
function toggleFilters() {
    var panel = document.getElementById('filterPanel');
    panel.classList.toggle('hidden');
}
function applyFilters() {
    document.getElementById('hLandType').value = document.getElementById('filterLandType').value;
    document.getElementById('hDistrict').value = document.getElementById('filterDistrict').value;
    document.getElementById('hMinPrice').value = document.getElementById('filterMinPrice').value;
    document.getElementById('hMaxPrice').value = document.getElementById('filterMaxPrice').value;
    document.getElementById('searchForm').submit();
}
function applySort() {
    document.getElementById('hSort').value = document.getElementById('sortSelect').value;
    document.getElementById('searchForm').submit();
}
function clearFilters() {
    document.getElementById('filterLandType').value = '0';
    document.getElementById('filterDistrict').value = '0';
    document.getElementById('filterMinPrice').value = '';
    document.getElementById('filterMaxPrice').value = '';
    applyFilters();
}
function removeFilter(name) {
    document.getElementById('h' + name.charAt(0).toUpperCase() + name.slice(1)).value = name.includes('Price') ? '' : '0';
    document.getElementById('searchForm').submit();
}
function toggleFav(propId, btn) {
    var icon = btn.querySelector('.material-symbols-outlined');
    var isFav = icon.classList.contains('filled');
    fetch('${pageContext.request.contextPath}/user/favorite', {
        method: 'POST',
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: 'propertyId=' + propId + '&action=' + (isFav ? 'remove' : 'add')
    }).then(function(r){return r.json()}).then(function(d){
        if (d.favorited) { icon.classList.add('filled','text-red-500'); icon.classList.remove('text-slate-400'); showToast('Added to favorites','success'); }
        else { icon.classList.remove('filled','text-red-500'); icon.classList.add('text-slate-400'); showToast('Removed from favorites','info'); }
    });
}
// Auto-open filters if any are active
<c:if test="${selectedLandType > 0 || selectedDistrict > 0 || minPrice != null || maxPrice != null}">
document.getElementById('filterPanel').classList.remove('hidden');
</c:if>
</script>
</body></html>
