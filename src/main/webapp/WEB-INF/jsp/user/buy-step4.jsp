<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Real Estate - Buy Property Step 4</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4 pb-24">
    <div class="w-full max-w-[800px] bg-white dark:bg-slate-900 rounded-2xl shadow-sm border border-slate-200 dark:border-slate-800 overflow-hidden">
        <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800 flex items-center justify-between">
            <div>
                <h1 class="text-xl font-bold text-slate-800 dark:text-white">Step 4 of 4: Preferences</h1>
                <p class="text-sm text-slate-500 dark:text-slate-400 mt-1">Specify your requirements and preferences for the property.</p>
            </div>
            <div class="circular-progress shadow-sm shrink-0" style="background: conic-gradient(#0f766e 360deg, #e2e8f0 0deg)">
                <span class="dark:text-white">4/4</span>
            </div>
        </div>
        <form action="${pageContext.request.contextPath}/user/buy/step4" method="post">
        <input type="hidden" name="_csrf" value="${_csrf}"/>
        <div class="p-8 space-y-8">
            <section>
                <h3 class="text-lg font-bold text-slate-800 dark:text-slate-100 mb-4 flex items-center gap-2">
                    <span class="material-symbols-outlined text-primary">add_road</span> Preferred Road Access
                </h3>
                <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                    <c:forEach var="rt" items="${roadTypes}">
                        <label class="relative cursor-pointer group">
                            <input type="radio" name="roadTypeId" value="${rt.itemId}" class="peer sr-only"/>
                            <div class="p-4 rounded-xl border border-slate-200 peer-checked:border-primary peer-checked:bg-teal-50 dark:peer-checked:bg-teal-900/10 transition-all flex items-center gap-3">
                                <div class="w-10 h-10 rounded-lg bg-slate-100 dark:bg-slate-700 flex items-center justify-center text-slate-500 peer-checked:text-primary"><span class="material-symbols-outlined">edit_road</span></div>
                                <div class="flex-grow"><p class="font-bold text-slate-900 dark:text-white text-sm">${rt.name}</p></div>
                            </div>
                        </label>
                    </c:forEach>
                </div>
            </section>
            <section>
                <h3 class="text-lg font-bold text-slate-800 dark:text-slate-100 mb-4 flex items-center gap-2"><span class="material-symbols-outlined text-primary">stars</span> Required Features</h3>
                <div class="grid grid-cols-2 sm:grid-cols-3 gap-3">
                    <c:forEach var="f" items="${features}">
                        <label class="cursor-pointer">
                            <input type="checkbox" name="featureId" value="${f.itemId}" class="sr-only peer"/>
                            <div class="px-4 py-3 rounded-xl border border-slate-200 peer-checked:border-primary peer-checked:bg-teal-50 text-center text-sm font-bold transition-all">${f.name}</div>
                        </label>
                    </c:forEach>
                </div>
            </section>
            <section>
                <h3 class="text-lg font-bold text-slate-800 mb-4 flex items-center gap-2"><span class="material-symbols-outlined text-primary">edit_note</span> Notes for Broker</h3>
                <textarea name="notesForBroker" class="w-full rounded-2xl border-slate-200 dark:bg-slate-800 min-h-[140px] p-4 text-sm" placeholder="Describe any specific requirements..."></textarea>
            </section>
        </div>
        <div class="bg-white dark:bg-slate-900 px-8 py-5 flex justify-between items-center border-t border-slate-100 dark:border-slate-800">
            <a href="${pageContext.request.contextPath}/user/buy/step3" class="px-6 py-2.5 rounded-xl border border-slate-300 text-slate-700 font-bold hover:bg-slate-50 flex items-center gap-2 text-sm">
                <span class="material-symbols-outlined text-[18px]">arrow_back</span> Back
            </a>
            <button type="submit" class="px-8 py-2.5 rounded-xl bg-primary hover:bg-primary-dark text-white font-bold shadow-md active:scale-95 flex items-center gap-2 text-sm">
                <span class="material-symbols-outlined text-[18px]">check_circle</span> Submit Request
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
