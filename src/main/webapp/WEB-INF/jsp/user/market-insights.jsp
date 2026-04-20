<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - Market Insights</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.7/dist/chart.umd.min.js"></script>
</head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-5xl">
    <div class="mb-6 animate-fade-in">
        <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white flex items-center gap-2">
            <span class="material-symbols-outlined text-primary text-2xl filled">insights</span>Market Insights
        </h1>
        <p class="text-sm text-slate-500 mt-1">Real-time market analytics and trends</p>
    </div>

    <!-- Summary Cards -->
    <div class="grid grid-cols-2 md:grid-cols-3 gap-3 mb-6 animate-slide-up">
        <div class="bg-gradient-to-br from-primary to-emerald-600 rounded-2xl p-4 text-white">
            <span class="text-3xl font-extrabold">${totalProperties}</span>
            <p class="text-xs font-bold opacity-80 mt-1">Active Listings</p>
        </div>
        <div class="bg-gradient-to-br from-blue-600 to-violet-600 rounded-2xl p-4 text-white">
            <span class="text-3xl font-extrabold"><fmt:formatNumber value="${totalValue / 10000000}" pattern="#,##0.0"/>Cr</span>
            <p class="text-xs font-bold opacity-80 mt-1">Total Listed Value</p>
        </div>
        <div class="bg-gradient-to-br from-amber-500 to-orange-500 rounded-2xl p-4 text-white col-span-2 md:col-span-1">
            <span class="text-3xl font-extrabold">${landTypeDistribution.size()}</span>
            <p class="text-xs font-bold opacity-80 mt-1">Land Types</p>
        </div>
    </div>

    <!-- Charts Grid -->
    <div class="grid md:grid-cols-2 gap-4">
        <!-- Avg Price by District -->
        <div class="bg-white dark:bg-surface-dark rounded-2xl p-5 shadow-sm border border-slate-100 dark:border-slate-700 animate-slide-up">
            <h3 class="font-bold text-slate-800 dark:text-white text-sm mb-3 flex items-center gap-2">
                <span class="material-symbols-outlined text-primary text-lg">bar_chart</span>Avg Price by District
            </h3>
            <canvas id="districtChart" height="250"></canvas>
        </div>

        <!-- Land Type Distribution -->
        <div class="bg-white dark:bg-surface-dark rounded-2xl p-5 shadow-sm border border-slate-100 dark:border-slate-700 animate-slide-up">
            <h3 class="font-bold text-slate-800 dark:text-white text-sm mb-3 flex items-center gap-2">
                <span class="material-symbols-outlined text-primary text-lg">donut_large</span>Land Type Distribution
            </h3>
            <canvas id="landTypeChart" height="250"></canvas>
        </div>

        <!-- Price Range Distribution -->
        <div class="bg-white dark:bg-surface-dark rounded-2xl p-5 shadow-sm border border-slate-100 dark:border-slate-700 animate-slide-up">
            <h3 class="font-bold text-slate-800 dark:text-white text-sm mb-3 flex items-center gap-2">
                <span class="material-symbols-outlined text-primary text-lg">histogram</span>Price Distribution
            </h3>
            <canvas id="priceChart" height="250"></canvas>
        </div>

        <!-- Listing Trend -->
        <div class="bg-white dark:bg-surface-dark rounded-2xl p-5 shadow-sm border border-slate-100 dark:border-slate-700 animate-slide-up">
            <h3 class="font-bold text-slate-800 dark:text-white text-sm mb-3 flex items-center gap-2">
                <span class="material-symbols-outlined text-primary text-lg">trending_up</span>New Listings (30 days)
            </h3>
            <canvas id="trendChart" height="250"></canvas>
        </div>

        <!-- Geographic Distribution -->
        <div class="bg-white dark:bg-surface-dark rounded-2xl p-5 shadow-sm border border-slate-100 dark:border-slate-700 md:col-span-2 animate-slide-up">
            <h3 class="font-bold text-slate-800 dark:text-white text-sm mb-3 flex items-center gap-2">
                <span class="material-symbols-outlined text-primary text-lg">map</span>Geographic Distribution
            </h3>
            <canvas id="geoChart" height="200"></canvas>
        </div>
    </div>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="browse"/></jsp:include>
<script>
var ctx = '${pageContext.request.contextPath}';
var colors = ['#16a34a','#2563eb','#9333ea','#ea580c','#dc2626','#0891b2','#ca8a04','#4f46e5','#059669','#be185d'];

// Avg Price by District
fetch(ctx+'/api/analytics/avg-price-by-district').then(function(r){return r.json()}).then(function(d){
    new Chart(document.getElementById('districtChart'),{type:'bar',data:{labels:d.map(function(i){return i.districtName}),datasets:[{label:'Avg Price/Unit',data:d.map(function(i){return i.avgPrice}),backgroundColor:colors.slice(0,d.length),borderRadius:6}]},options:{responsive:true,plugins:{legend:{display:false}},scales:{y:{beginAtZero:true}}}});
});

// Land Type Donut
fetch(ctx+'/api/analytics/land-type-distribution').then(function(r){return r.json()}).then(function(d){
    new Chart(document.getElementById('landTypeChart'),{type:'doughnut',data:{labels:d.map(function(i){return i.landType}),datasets:[{data:d.map(function(i){return i.count}),backgroundColor:colors}]},options:{responsive:true,plugins:{legend:{position:'bottom',labels:{font:{size:11}}}}}});
});

// Price Distribution
fetch(ctx+'/api/analytics/price-distribution').then(function(r){return r.json()}).then(function(d){
    new Chart(document.getElementById('priceChart'),{type:'bar',data:{labels:d.map(function(i){return i.range}),datasets:[{label:'Properties',data:d.map(function(i){return i.count}),backgroundColor:'rgba(22,163,74,0.5)',borderColor:'#16a34a',borderWidth:2,borderRadius:6}]},options:{responsive:true,plugins:{legend:{display:false}},scales:{y:{beginAtZero:true}}}});
});

// Listing Trend
fetch(ctx+'/api/analytics/listing-trend?days=30').then(function(r){return r.json()}).then(function(d){
    new Chart(document.getElementById('trendChart'),{type:'line',data:{labels:d.map(function(i){return i.date}),datasets:[{label:'New Listings',data:d.map(function(i){return i.count}),borderColor:'#2563eb',backgroundColor:'rgba(37,99,235,0.1)',fill:true,tension:0.4,pointRadius:3}]},options:{responsive:true,plugins:{legend:{display:false}},scales:{y:{beginAtZero:true}}}});
});

// Geographic
fetch(ctx+'/api/analytics/geographic').then(function(r){return r.json()}).then(function(d){
    new Chart(document.getElementById('geoChart'),{type:'bar',data:{labels:d.map(function(i){return i.district}),datasets:[{label:'Properties',data:d.map(function(i){return i.count}),backgroundColor:'rgba(147,51,234,0.5)',borderColor:'#9333ea',borderWidth:2,borderRadius:6}]},options:{indexAxis:'y',responsive:true,plugins:{legend:{display:false}},scales:{x:{beginAtZero:true}}}});
});
</script>
</body></html>
