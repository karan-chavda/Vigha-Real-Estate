<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - Property Analytics</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.7/dist/chart.umd.min.js"></script>
</head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-3xl">
    <a href="${pageContext.request.contextPath}/user/my-properties/" class="text-sm text-slate-500 font-bold flex items-center gap-1 mb-4"><span class="material-symbols-outlined text-lg">arrow_back</span>My Properties</a>
    <div class="bg-white dark:bg-surface-dark rounded-2xl p-5 border border-slate-100 dark:border-slate-700 shadow-sm mb-4 animate-fade-in">
        <h2 class="font-bold text-lg text-slate-800 dark:text-white">${property.propertyName}</h2>
        <p class="text-sm text-slate-500">${property.locationDisplay}</p>
    </div>

    <!-- Stats -->
    <div class="grid grid-cols-3 gap-3 mb-6 animate-slide-up">
        <div class="bg-white dark:bg-surface-dark rounded-2xl p-4 text-center border border-slate-100 dark:border-slate-700">
            <span class="text-2xl font-extrabold text-primary">${property.viewCount}</span>
            <p class="text-[10px] font-bold text-slate-500 uppercase mt-1">Total Views</p>
        </div>
        <div class="bg-white dark:bg-surface-dark rounded-2xl p-4 text-center border border-slate-100 dark:border-slate-700">
            <span class="text-2xl font-extrabold text-blue-600" id="favCount">-</span>
            <p class="text-[10px] font-bold text-slate-500 uppercase mt-1">Favorites</p>
        </div>
        <div class="bg-white dark:bg-surface-dark rounded-2xl p-4 text-center border border-slate-100 dark:border-slate-700">
            <span class="text-2xl font-extrabold text-amber-600">${property.status}</span>
            <p class="text-[10px] font-bold text-slate-500 uppercase mt-1">Status</p>
        </div>
    </div>

    <!-- View Trend Chart -->
    <div class="bg-white dark:bg-surface-dark rounded-2xl p-5 border border-slate-100 dark:border-slate-700 shadow-sm mb-4 animate-slide-up">
        <h3 class="font-bold text-sm text-slate-800 dark:text-white mb-3 flex items-center gap-2">
            <span class="material-symbols-outlined text-primary text-lg">visibility</span>Views (Last 30 Days)
        </h3>
        <canvas id="viewChart" height="200"></canvas>
    </div>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="profile"/></jsp:include>
<script>
fetch('${pageContext.request.contextPath}/api/analytics/property-views?propertyId=${property.propertyId}&days=30')
    .then(function(r){return r.json()}).then(function(d){
        new Chart(document.getElementById('viewChart'),{type:'line',data:{labels:d.map(function(i){return i.date}),datasets:[{label:'Views',data:d.map(function(i){return i.views}),borderColor:'#16a34a',backgroundColor:'rgba(22,163,74,0.1)',fill:true,tension:0.4,pointRadius:4,pointBackgroundColor:'#16a34a'}]},options:{responsive:true,plugins:{legend:{display:false}},scales:{y:{beginAtZero:true}}}});
    });
</script>
</body></html>
