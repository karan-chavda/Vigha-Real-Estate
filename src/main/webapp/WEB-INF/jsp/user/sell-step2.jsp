<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Real Estate - Sell Property Step 2</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4 pb-24">
    <div class="w-full max-w-[800px] bg-white dark:bg-slate-900 rounded-2xl shadow-sm border border-slate-200 dark:border-slate-800 overflow-hidden">
        <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800 flex items-center justify-between">
            <div>
                <h1 class="text-xl font-bold text-slate-800 dark:text-white">Step 2 of 4: Location Details</h1>
                <p class="text-sm text-slate-500 dark:text-slate-400 mt-1">Please provide accurate location details.</p>
            </div>
            <div class="circular-progress shadow-sm shrink-0" style="background: conic-gradient(#0f766e 180deg, #e2e8f0 0deg)">
                <span class="dark:text-white">2/4</span>
            </div>
        </div>
        <form action="${pageContext.request.contextPath}/user/sell/step2" method="post">
        <div class="p-8">
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-8">
                <div class="space-y-2">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">State*</label>
                    <select name="stateId" id="stateId" class="w-full rounded-xl border-slate-200 dark:bg-slate-800" onchange="loadDistricts(this.value)" required>
                        <option value="" disabled selected>Select State</option>
                        <c:forEach var="s" items="${states}">
                            <option value="${s.itemId}">${s.name}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="space-y-2">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">District*</label>
                    <select name="districtId" id="districtId" class="w-full rounded-xl border-slate-200 dark:bg-slate-800" onchange="loadTalukas(this.value)" required>
                        <option value="" disabled selected>Select District</option>
                    </select>
                </div>
                <div class="space-y-2">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Taluka*</label>
                    <select name="talukaId" id="talukaId" class="w-full rounded-xl border-slate-200 dark:bg-slate-800" onchange="loadVillages(this.value)" required>
                        <option value="" disabled selected>Select Taluka</option>
                    </select>
                </div>
                <div class="space-y-2">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Village / Area*</label>
                    <select name="villageId" id="villageId" class="w-full rounded-xl border-slate-200 dark:bg-slate-800" required>
                        <option value="" disabled selected>Select Village / Area</option>
                    </select>
                </div>
            </div>
            <div class="flex items-start gap-3 p-4 bg-primary/5 rounded-xl border border-primary/10">
                <span class="material-symbols-outlined text-primary">location_on</span>
                <div><p class="text-sm font-bold text-slate-800 dark:text-slate-200">Accuracy Matters</p><p class="text-xs text-slate-500">Precise location improves listing visibility.</p></div>
            </div>
        </div>
        <div class="bg-white dark:bg-slate-900 px-8 py-5 flex justify-between items-center border-t border-slate-100 dark:border-slate-800">
            <a href="${pageContext.request.contextPath}/user/sell/step1" class="px-6 py-2.5 rounded-xl border border-slate-300 text-slate-700 font-bold hover:bg-slate-50 flex items-center gap-2 text-sm">
                <span class="material-symbols-outlined text-[18px]">arrow_back</span> Back
            </a>
            <button type="submit" class="px-8 py-2.5 rounded-xl bg-primary hover:bg-primary-dark text-white font-bold shadow-md flex items-center gap-2 text-sm">
                Next Step <span class="material-symbols-outlined text-[18px]">arrow_forward</span>
            </button>
        </div>
        </form>
    </div>
</main>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp">
    <jsp:param name="activeTab" value="sell"/>
</jsp:include>
<script>
var ctx = '${pageContext.request.contextPath}';
function loadDistricts(stateId) {
    fetch(ctx+'/api/location/districts?stateId='+stateId).then(r=>r.json()).then(data=>{
        var sel=document.getElementById('districtId');
        sel.innerHTML='<option value="" disabled selected>Select District</option>';
        data.forEach(d=>{sel.innerHTML+='<option value="'+d.id+'">'+d.name+'</option>';});
        document.getElementById('talukaId').innerHTML='<option value="" disabled selected>Select Taluka</option>';
        document.getElementById('villageId').innerHTML='<option value="" disabled selected>Select Village / Area</option>';
    });
}
function loadTalukas(districtId) {
    fetch(ctx+'/api/location/talukas?districtId='+districtId).then(r=>r.json()).then(data=>{
        var sel=document.getElementById('talukaId');
        sel.innerHTML='<option value="" disabled selected>Select Taluka</option>';
        data.forEach(d=>{sel.innerHTML+='<option value="'+d.id+'">'+d.name+'</option>';});
        document.getElementById('villageId').innerHTML='<option value="" disabled selected>Select Village / Area</option>';
    });
}
function loadVillages(talukaId) {
    fetch(ctx+'/api/location/villages?talukaId='+talukaId).then(r=>r.json()).then(data=>{
        var sel=document.getElementById('villageId');
        sel.innerHTML='<option value="" disabled selected>Select Village / Area</option>';
        data.forEach(d=>{sel.innerHTML+='<option value="'+d.id+'">'+d.name+'</option>';});
    });
}
</script>
</body>
</html>
