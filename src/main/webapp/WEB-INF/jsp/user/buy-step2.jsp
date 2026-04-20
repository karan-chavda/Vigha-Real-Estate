<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Real Estate - Buy Property Step 2</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4 pb-24">
    <div class="w-full max-w-[800px] bg-white dark:bg-slate-900 rounded-2xl shadow-sm border border-slate-200 dark:border-slate-800 overflow-hidden">
        <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800 flex items-center justify-between">
            <div>
                <h1 class="text-xl font-bold text-slate-800 dark:text-white">Step 2 of 4: Preferred Location</h1>
                <p class="text-sm text-slate-500 dark:text-slate-400 mt-1">Specify where you are looking to buy property.</p>
            </div>
            <div class="circular-progress shadow-sm shrink-0" style="background: conic-gradient(#0f766e 180deg, #e2e8f0 0deg)">
                <span class="dark:text-white">2/4</span>
            </div>
        </div>
        <form action="${pageContext.request.contextPath}/user/buy/step2" method="post">
        <input type="hidden" name="_csrf" value="${_csrf}"/>
        <div class="p-8">
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-8">
                <div class="space-y-1">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">State*</label>
                    <div class="relative">
                        <select name="stateId" id="stateId" class="w-full pl-4 pr-10 py-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 appearance-none" onchange="loadDistricts(this.value)" required>
                            <option disabled selected>State</option>
                            <c:forEach var="s" items="${states}">
                                <option value="${s.itemId}">${s.name}</option>
                            </c:forEach>
                        </select>
                        <div class="absolute inset-y-0 right-0 flex items-center px-3 pointer-events-none text-slate-500">
                            <span class="material-symbols-outlined text-[20px]">expand_more</span>
                        </div>
                    </div>
                </div>
                <div class="space-y-1">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">District*</label>
                    <div class="relative">
                        <select name="districtId" id="districtId" class="w-full pl-4 pr-10 py-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 appearance-none" onchange="loadTalukas(this.value)" required>
                            <option disabled selected>District</option>
                        </select>
                        <div class="absolute inset-y-0 right-0 flex items-center px-3 pointer-events-none text-slate-500">
                            <span class="material-symbols-outlined text-[20px]">expand_more</span>
                        </div>
                    </div>
                </div>
                <div class="space-y-1">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Taluka*</label>
                    <div class="relative">
                        <select name="talukaId" id="talukaId" class="w-full pl-4 pr-10 py-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 appearance-none" onchange="loadVillages(this.value)" required>
                            <option disabled selected>Taluka</option>
                        </select>
                        <div class="absolute inset-y-0 right-0 flex items-center px-3 pointer-events-none text-slate-500">
                            <span class="material-symbols-outlined text-[20px]">expand_more</span>
                        </div>
                    </div>
                </div>
                <div class="space-y-1">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Village/Area*</label>
                    <div class="relative">
                        <select name="villageId" id="villageId" class="w-full pl-4 pr-10 py-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 appearance-none" required>
                            <option disabled selected>Village/Area</option>
                        </select>
                        <div class="absolute inset-y-0 right-0 flex items-center px-3 pointer-events-none text-slate-500">
                            <span class="material-symbols-outlined text-[20px]">expand_more</span>
                        </div>
                    </div>
                </div>
            </div>
            <div class="flex items-start gap-2 p-4 bg-slate-50 dark:bg-slate-800/50 rounded-2xl border border-slate-100 dark:border-slate-700 text-slate-500 text-xs">
                <span class="material-symbols-outlined text-[18px] text-slate-400 mt-0.5">info</span>
                <p>Selecting a precise location helps us find the most relevant property listings for you.</p>
            </div>
        </div>
        <div class="bg-white dark:bg-slate-900 px-8 py-5 flex justify-between items-center border-t border-slate-100 dark:border-slate-800">
            <a href="${pageContext.request.contextPath}/user/buy/step1" class="px-6 py-2.5 rounded-xl border border-slate-300 dark:border-slate-600 text-slate-700 dark:text-slate-300 font-bold hover:bg-slate-50 flex items-center gap-2 text-sm">
                <span class="material-symbols-outlined text-[18px]">arrow_back</span> Back
            </a>
            <button type="submit" class="px-8 py-2.5 rounded-xl bg-primary hover:bg-primary-dark text-white font-bold shadow-md active:scale-95 flex items-center gap-2 text-sm">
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
function loadDistricts(v){fetch(ctx+'/api/location/districts?stateId='+v).then(r=>r.json()).then(d=>{var s=document.getElementById('districtId');s.innerHTML='<option disabled selected>District</option>';d.forEach(i=>{s.innerHTML+='<option value="'+i.id+'">'+i.name+'</option>';});document.getElementById('talukaId').innerHTML='<option disabled selected>Taluka</option>';document.getElementById('villageId').innerHTML='<option disabled selected>Village/Area</option>';});}
function loadTalukas(v){fetch(ctx+'/api/location/talukas?districtId='+v).then(r=>r.json()).then(d=>{var s=document.getElementById('talukaId');s.innerHTML='<option disabled selected>Taluka</option>';d.forEach(i=>{s.innerHTML+='<option value="'+i.id+'">'+i.name+'</option>';});document.getElementById('villageId').innerHTML='<option disabled selected>Village/Area</option>';});}
function loadVillages(v){fetch(ctx+'/api/location/villages?talukaId='+v).then(r=>r.json()).then(d=>{var s=document.getElementById('villageId');s.innerHTML='<option disabled selected>Village/Area</option>';d.forEach(i=>{s.innerHTML+='<option value="'+i.id+'">'+i.name+'</option>';});});}
</script>
</body>
</html>
