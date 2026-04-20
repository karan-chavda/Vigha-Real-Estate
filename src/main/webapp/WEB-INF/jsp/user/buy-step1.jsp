<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Real Estate - Buy Property Step 1</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4 pb-24">
    <div class="w-full max-w-[800px] bg-white dark:bg-slate-900 rounded-2xl shadow-sm border border-slate-200 dark:border-slate-800 overflow-hidden">
        <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800 flex items-center justify-between">
            <div>
                <h1 class="text-xl font-bold text-slate-800 dark:text-white">Step 1 of 4: Requirements</h1>
                <p class="text-sm text-slate-500 dark:text-slate-400 mt-1">Please provide your property requirements</p>
            </div>
            <div class="circular-progress shadow-sm shrink-0" style="background: conic-gradient(#0f766e 90deg, #e2e8f0 0deg)">
                <span class="dark:text-white">1/4</span>
            </div>
        </div>
        <form action="${pageContext.request.contextPath}/user/buy/step1" method="post">
        <input type="hidden" name="_csrf" value="${_csrf}"/>
        <div class="p-8">
            <div class="grid grid-cols-1 gap-6 mb-8">
                <div class="space-y-2">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Desired Land Type <span class="text-red-500">*</span></label>
                    <div class="relative">
                        <select name="landTypeId" class="w-full pl-4 pr-10 py-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-700 dark:text-slate-200 focus:ring-2 focus:ring-primary/20 appearance-none" required>
                            <option disabled selected value="">Select Land Type</option>
                            <c:forEach var="landType" items="${landTypes}">
                                <option value="${landType.itemId}">${landType.name}</option>
                            </c:forEach>
                        </select>
                        <div class="absolute inset-y-0 right-0 flex items-center px-3 pointer-events-none text-slate-500">
                            <span class="material-symbols-outlined text-[20px]">expand_more</span>
                        </div>
                    </div>
                </div>
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div class="space-y-2">
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Preferred Property Name</label>
                        <input name="preferredName" class="w-full px-4 py-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800" placeholder="e.g. Green Valley Plot"/>
                    </div>
                    <div class="space-y-2">
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Target Area/Zone</label>
                        <input name="targetZone" class="w-full px-4 py-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800" placeholder="e.g. Near Highway, North Zone"/>
                    </div>
                </div>
                <div class="space-y-2">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Additional Requirements</label>
                    <textarea name="additionalRequirements" class="w-full px-4 py-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 resize-none" placeholder="Any specific requirements like corner plot, water availability, etc." rows="4"></textarea>
                </div>
            </div>
            <div class="flex items-start gap-3 p-4 bg-primary/5 rounded-2xl border border-primary/10">
                <span class="material-symbols-outlined text-[20px] text-primary mt-0.5">info</span>
                <div>
                    <p class="text-sm font-bold text-slate-800 dark:text-slate-200">Tip for better matches</p>
                    <p class="text-xs text-slate-500 dark:text-slate-400 mt-1">Providing specific details helps our algorithm find properties that perfectly align with your investment goals.</p>
                </div>
            </div>
        </div>
        <div class="bg-white dark:bg-slate-900 px-8 py-5 flex justify-end items-center border-t border-slate-100 dark:border-slate-800">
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
