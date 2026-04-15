<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Real Estate - My Properties</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
    <main class="container mx-auto px-4 py-6 max-w-5xl">
        <div class="bg-primary w-full rounded-2xl p-8 mb-6 text-white shadow-lg flex items-center gap-3 relative overflow-hidden">
            <span class="material-symbols-outlined text-3xl">real_estate_agent</span>
            <h1 class="text-2xl font-bold">My Properties</h1>
        </div>
        <div class="flex gap-4 mb-6">
            <button class="px-6 py-2 rounded-xl bg-primary/10 text-primary font-bold" id="btnSale" onclick="showTab('sale')">For Sale (${forSaleCount})</button>
            <button class="px-6 py-2 rounded-xl text-slate-500 font-bold" id="btnLooking" onclick="showTab('looking')">Looking For (${lookingForCount})</button>
        </div>
        <div id="tabSale">
            <c:choose>
                <c:when test="${not empty sellProperties}">
                    <div class="space-y-4">
                        <c:forEach var="prop" items="${sellProperties}">
                            <div class="bg-white dark:bg-slate-900 rounded-2xl shadow-sm border border-slate-200 p-6 flex items-center justify-between">
                                <div>
                                    <h3 class="font-bold text-slate-800 dark:text-white">${prop.propertyName}</h3>
                                    <p class="text-xs text-slate-500">${prop.landTypeName} &bull; ${prop.villageName != null ? prop.villageName : 'N/A'}</p>
                                </div>
                                <span class="status-badge status-${prop.status == 'ACTIVE' ? 'active' : prop.status == 'PENDING' ? 'pending' : 'sold'}">${prop.status}</span>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="bg-white dark:bg-slate-900 rounded-2xl shadow-sm border border-slate-200 p-12 flex flex-col items-center justify-center text-center min-h-[400px]">
                        <div class="w-24 h-24 bg-slate-50 dark:bg-slate-800 rounded-full flex items-center justify-center mb-6 text-slate-300 ring-4 ring-slate-50">
                            <span class="material-symbols-outlined text-5xl">holiday_village</span>
                        </div>
                        <h2 class="text-xl font-bold mb-2">No properties listed</h2>
                        <a href="${pageContext.request.contextPath}/user/sell/step1" class="bg-primary hover:bg-primary-dark text-white px-6 py-3 rounded-xl font-bold shadow-md flex items-center gap-2 group mt-4">
                            <span class="material-symbols-outlined text-xl group-hover:rotate-90 transition-transform">add</span> Add Property
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
        <div id="tabLooking" style="display:none">
            <c:choose>
                <c:when test="${not empty buyRequirements}">
                    <div class="space-y-4">
                        <c:forEach var="req" items="${buyRequirements}">
                            <div class="bg-white dark:bg-slate-900 rounded-2xl shadow-sm border border-slate-200 p-6">
                                <h3 class="font-bold text-slate-800 dark:text-white">${req.landTypeName != null ? req.landTypeName : 'Property Requirement'}</h3>
                                <p class="text-xs text-slate-500">${req.preferredName} &bull; ${req.targetZone}</p>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="bg-white dark:bg-slate-900 rounded-2xl shadow-sm border border-slate-200 p-12 flex flex-col items-center justify-center text-center min-h-[400px]">
                        <div class="w-24 h-24 bg-slate-50 dark:bg-slate-800 rounded-full flex items-center justify-center mb-6 text-slate-300 ring-4 ring-slate-50">
                            <span class="material-symbols-outlined text-5xl">search</span>
                        </div>
                        <h2 class="text-xl font-bold mb-2">No buy requests yet</h2>
                        <a href="${pageContext.request.contextPath}/user/buy/step1" class="bg-primary hover:bg-primary-dark text-white px-6 py-3 rounded-xl font-bold shadow-md flex items-center gap-2 group mt-4">
                            <span class="material-symbols-outlined text-xl group-hover:rotate-90 transition-transform">add</span> Create Buy Request
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp">
    <jsp:param name="activeTab" value="sell"/>
</jsp:include>
<script>
function showTab(t){
    document.getElementById('tabSale').style.display=t==='sale'?'':'none';
    document.getElementById('tabLooking').style.display=t==='looking'?'':'none';
    document.getElementById('btnSale').className=t==='sale'?'px-6 py-2 rounded-xl bg-primary/10 text-primary font-bold':'px-6 py-2 rounded-xl text-slate-500 font-bold';
    document.getElementById('btnLooking').className=t==='looking'?'px-6 py-2 rounded-xl bg-primary/10 text-primary font-bold':'px-6 py-2 rounded-xl text-slate-500 font-bold';
}
</script>
</body>
</html>
