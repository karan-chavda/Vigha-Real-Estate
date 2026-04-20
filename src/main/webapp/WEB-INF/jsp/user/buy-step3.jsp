<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Real Estate - Buy Property Step 3</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4 pb-24">
    <div class="w-full max-w-[800px] bg-white dark:bg-slate-900 rounded-2xl shadow-sm border border-slate-200 dark:border-slate-800 overflow-hidden">
        <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800 flex items-center justify-between">
            <div>
                <h1 class="text-xl font-bold text-slate-800 dark:text-white">Step 3 of 4: Area &amp; Budget</h1>
                <p class="text-sm text-slate-500 dark:text-slate-400 mt-1">Specify your preferred area measurements and budget range.</p>
            </div>
            <div class="circular-progress shadow-sm shrink-0" style="background: conic-gradient(#0f766e 270deg, #e2e8f0 0deg)">
                <span class="dark:text-white">3/4</span>
            </div>
        </div>
        <form action="${pageContext.request.contextPath}/user/buy/step3" method="post">
        <input type="hidden" name="_csrf" value="${_csrf}"/>
        <div class="p-8 space-y-8">
            <div>
                <div class="flex items-center gap-3 mb-5">
                    <div class="w-10 h-10 rounded-lg bg-emerald-50 dark:bg-emerald-900/20 text-emerald-600 dark:text-emerald-400 flex items-center justify-center border border-emerald-100 dark:border-emerald-900/30">
                        <span class="material-symbols-outlined text-[20px]">square_foot</span>
                    </div>
                    <div>
                        <h2 class="text-lg font-bold text-slate-800 dark:text-white">Area Needed</h2>
                        <p class="text-xs text-slate-500">Select unit and define range</p>
                    </div>
                </div>
                <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                    <select name="areaUnitId" class="px-4 py-3 rounded-xl border-slate-300 dark:bg-slate-800 text-sm font-bold">
                        <c:forEach var="u" items="${areaUnits}">
                            <option value="${u.itemId}">${u.name}</option>
                        </c:forEach>
                    </select>
                    <input name="minArea" class="px-4 py-3 rounded-xl border-slate-300 dark:bg-slate-800 text-sm" placeholder="Min Area" type="number" step="0.01"/>
                    <input name="maxArea" class="px-4 py-3 rounded-xl border-slate-300 dark:bg-slate-800 text-sm" placeholder="Max Area" type="number" step="0.01"/>
                </div>
            </div>
            <div class="border-t border-slate-100 dark:border-slate-800"></div>
            <div>
                <div class="flex items-center gap-3 mb-5">
                    <div class="w-10 h-10 rounded-lg bg-blue-50 dark:bg-blue-900/20 text-blue-600 flex items-center justify-center border border-blue-100">
                        <span class="material-symbols-outlined text-[20px]">attach_money</span>
                    </div>
                    <div>
                        <h2 class="text-lg font-bold text-slate-800 dark:text-white">Budget Range</h2>
                        <p class="text-xs text-slate-500">Set your financial limits</p>
                    </div>
                </div>
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div class="relative"><span class="absolute inset-y-0 left-0 pl-3 flex items-center text-slate-500">&#8377;</span><input name="minBudget" class="w-full pl-8 py-3 rounded-xl border-slate-300 dark:bg-slate-800" placeholder="Min Price" type="number" step="0.01"/></div>
                    <div class="relative"><span class="absolute inset-y-0 left-0 pl-3 flex items-center text-slate-500">&#8377;</span><input name="maxBudget" class="w-full pl-8 py-3 rounded-xl border-slate-300 dark:bg-slate-800" placeholder="Max Price" type="number" step="0.01"/></div>
                </div>
            </div>
        </div>
        <div class="bg-white dark:bg-slate-900 px-8 py-5 flex justify-between items-center border-t border-slate-100 dark:border-slate-800">
            <a href="${pageContext.request.contextPath}/user/buy/step2" class="px-6 py-2.5 rounded-xl border border-slate-300 text-slate-700 font-bold hover:bg-slate-50 flex items-center gap-2 text-sm">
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
</body>
</html>
