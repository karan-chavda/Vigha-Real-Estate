<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha — Compare Properties</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<main class="flex-grow py-10 px-4 pb-24">
    <div class="max-w-6xl mx-auto animate-fade-in">
        <div class="flex items-center justify-between mb-8">
            <div>
                <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white">Compare Properties</h1>
                <p class="text-sm text-slate-500 mt-0.5">Side-by-side comparison of selected properties</p>
            </div>
            <div class="flex gap-3">
                <a href="${pageContext.request.contextPath}/user/browse" class="px-4 py-2 rounded-xl border border-slate-300 dark:border-slate-600 text-slate-700 dark:text-slate-300 font-bold text-sm hover:bg-slate-100 dark:hover:bg-slate-800 flex items-center gap-2 transition-all">
                    <span class="material-symbols-outlined text-[18px]">add</span> Add More
                </a>
                <button onclick="clearCompare()" class="px-4 py-2 rounded-xl border border-red-200 dark:border-red-500/30 text-red-600 font-bold text-sm hover:bg-red-50 dark:hover:bg-red-500/10 flex items-center gap-2 transition-all">
                    <span class="material-symbols-outlined text-[18px]">delete_sweep</span> Clear All
                </button>
            </div>
        </div>

        <c:choose>
            <c:when test="${empty compareProperties}">
                <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-16 text-center">
                    <span class="material-symbols-outlined text-6xl text-slate-300 dark:text-slate-600 mb-4">compare_arrows</span>
                    <h3 class="text-xl font-extrabold text-slate-700 dark:text-slate-300 mb-2">No properties to compare</h3>
                    <p class="text-sm text-slate-500 mb-6">Browse properties and click the compare button to add up to 3 properties.</p>
                    <a href="${pageContext.request.contextPath}/user/browse" class="inline-flex items-center gap-2 px-6 py-3 rounded-xl bg-primary text-white font-bold text-sm shadow-md hover:bg-primary-dark transition-all">
                        <span class="material-symbols-outlined text-[18px]">search</span> Browse Properties
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="overflow-x-auto">
                    <table class="w-full bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden">
                        <thead>
                            <tr class="bg-slate-50 dark:bg-slate-800">
                                <th class="p-4 text-left text-xs font-bold uppercase text-slate-500 w-40">Feature</th>
                                <c:forEach var="p" items="${compareProperties}">
                                    <th class="p-4 text-center min-w-[220px] border-l border-slate-100 dark:border-slate-700">
                                        <div class="relative">
                                            <button onclick="removeFromCompare(${p.propertyId})" class="absolute -top-1 -right-1 w-6 h-6 bg-red-100 dark:bg-red-500/20 text-red-600 rounded-full flex items-center justify-center text-xs hover:bg-red-200 transition-all" title="Remove">
                                                <span class="material-symbols-outlined text-[14px]">close</span>
                                            </button>
                                            <c:choose>
                                                <c:when test="${not empty p.imagePaths}">
                                                    <img src="${pageContext.request.contextPath}/uploads/${p.imagePaths[0]}" class="w-full h-28 object-cover rounded-xl mb-3"/>
                                                </c:when>
                                                <c:otherwise>
                                                    <div class="w-full h-28 bg-slate-100 dark:bg-slate-700 rounded-xl mb-3 flex items-center justify-center">
                                                        <span class="material-symbols-outlined text-3xl text-slate-400">image</span>
                                                    </div>
                                                </c:otherwise>
                                            </c:choose>
                                            <p class="text-sm font-extrabold text-slate-800 dark:text-white line-clamp-1">${p.propertyName}</p>
                                        </div>
                                    </th>
                                </c:forEach>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100 dark:divide-slate-700">
                            <tr>
                                <td class="p-4 text-sm font-bold text-slate-600 dark:text-slate-400">Price</td>
                                <c:forEach var="p" items="${compareProperties}">
                                    <td class="p-4 text-center border-l border-slate-100 dark:border-slate-700">
                                        <span class="text-lg font-extrabold text-primary">${p.formattedPrice}</span>
                                        <c:if test="${p.negotiable}"><br/><span class="text-xs text-slate-400">Negotiable</span></c:if>
                                    </td>
                                </c:forEach>
                            </tr>
                            <tr class="bg-slate-50/50 dark:bg-slate-800/30">
                                <td class="p-4 text-sm font-bold text-slate-600 dark:text-slate-400">Type</td>
                                <c:forEach var="p" items="${compareProperties}">
                                    <td class="p-4 text-center text-sm font-bold border-l border-slate-100 dark:border-slate-700">${p.landTypeName}</td>
                                </c:forEach>
                            </tr>
                            <tr>
                                <td class="p-4 text-sm font-bold text-slate-600 dark:text-slate-400">Location</td>
                                <c:forEach var="p" items="${compareProperties}">
                                    <td class="p-4 text-center text-sm border-l border-slate-100 dark:border-slate-700">${p.locationDisplay}</td>
                                </c:forEach>
                            </tr>
                            <tr class="bg-slate-50/50 dark:bg-slate-800/30">
                                <td class="p-4 text-sm font-bold text-slate-600 dark:text-slate-400">Address</td>
                                <c:forEach var="p" items="${compareProperties}">
                                    <td class="p-4 text-center text-sm border-l border-slate-100 dark:border-slate-700">${not empty p.addressLine ? p.addressLine : '—'}</td>
                                </c:forEach>
                            </tr>
                            <tr>
                                <td class="p-4 text-sm font-bold text-slate-600 dark:text-slate-400">Views</td>
                                <c:forEach var="p" items="${compareProperties}">
                                    <td class="p-4 text-center text-sm font-bold border-l border-slate-100 dark:border-slate-700">${p.viewCount}</td>
                                </c:forEach>
                            </tr>
                            <tr class="bg-slate-50/50 dark:bg-slate-800/30">
                                <td class="p-4 text-sm font-bold text-slate-600 dark:text-slate-400">Status</td>
                                <c:forEach var="p" items="${compareProperties}">
                                    <td class="p-4 text-center border-l border-slate-100 dark:border-slate-700">
                                        <span class="status-badge status-${p.status.toLowerCase()}">${p.status}</span>
                                    </td>
                                </c:forEach>
                            </tr>
                            <tr>
                                <td class="p-4 text-sm font-bold text-slate-600 dark:text-slate-400">Features</td>
                                <c:forEach var="p" items="${compareProperties}">
                                    <td class="p-4 text-center border-l border-slate-100 dark:border-slate-700">
                                        <div class="flex flex-wrap gap-1 justify-center">
                                            <c:forEach var="fn" items="${p.featureNames}">
                                                <span class="px-2 py-0.5 bg-primary/10 text-primary text-[10px] font-bold rounded-md">${fn}</span>
                                            </c:forEach>
                                            <c:if test="${empty p.featureNames}">
                                                <span class="text-xs text-slate-400">—</span>
                                            </c:if>
                                        </div>
                                    </td>
                                </c:forEach>
                            </tr>
                            <tr class="bg-slate-50/50 dark:bg-slate-800/30">
                                <td class="p-4 text-sm font-bold text-slate-600 dark:text-slate-400">Actions</td>
                                <c:forEach var="p" items="${compareProperties}">
                                    <td class="p-4 text-center border-l border-slate-100 dark:border-slate-700">
                                        <a href="${pageContext.request.contextPath}/user/browse/view?id=${p.propertyId}" class="inline-flex items-center gap-1 px-4 py-2 rounded-lg bg-primary text-white text-xs font-bold hover:bg-primary-dark transition-all">
                                            View <span class="material-symbols-outlined text-[14px]">arrow_forward</span>
                                        </a>
                                    </td>
                                </c:forEach>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</main>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp">
    <jsp:param name="activeTab" value="browse"/>
</jsp:include>
<script>
var ctx = '${pageContext.request.contextPath}';
function removeFromCompare(id) {
    fetch(ctx+'/user/compare/remove?id='+id).then(r=>r.json()).then(function(d){
        if(d.success) location.reload();
    });
}
function clearCompare() {
    fetch(ctx+'/user/compare/clear').then(r=>r.json()).then(function(d){
        if(d.success) location.reload();
    });
}
</script>
</body>
</html>
