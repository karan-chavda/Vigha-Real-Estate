<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha — Features & Details</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4 pb-24">
    <div class="w-full max-w-[800px] animate-fade-in">
        <div class="flex items-center gap-2 mb-8">
            <c:forEach var="i" begin="1" end="5">
                <div class="flex-1 h-1.5 rounded-full ${i <= 4 ? 'bg-primary' : 'bg-slate-200 dark:bg-slate-700'}"></div>
            </c:forEach>
        </div>

        <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden">
            <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800">
                <p class="text-xs font-bold text-primary uppercase tracking-wider mb-1">Step 4 of 5</p>
                <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white">Features & Details</h1>
                <p class="text-sm text-slate-500 mt-1">Select amenities and provide additional details</p>
            </div>
            <form action="${pageContext.request.contextPath}/user/sell/step4" method="post" id="step4Form">
            <input type="hidden" name="_csrf" value="${_csrf}"/>
            <div class="p-8 space-y-8">
                <!-- Features Grid -->
                <section>
                    <h3 class="text-base font-extrabold mb-4 flex items-center gap-2 text-slate-800 dark:text-white">
                        <span class="material-symbols-outlined text-primary filled">stars</span> Amenities & Features
                    </h3>
                    <div class="grid grid-cols-2 sm:grid-cols-3 gap-3">
                        <c:forEach var="f" items="${features}">
                            <label class="cursor-pointer group">
                                <input type="checkbox" name="featureId" value="${f.itemId}" class="sr-only peer"/>
                                <input type="hidden" name="featureName" value="${f.name}" disabled class="feature-name-hidden"/>
                                <div class="p-3.5 border-2 border-slate-200 dark:border-slate-700 rounded-xl text-sm font-bold text-center transition-all
                                            hover:border-primary/40 hover:bg-primary/5
                                            peer-checked:border-primary peer-checked:bg-primary/10 peer-checked:text-primary
                                            flex items-center justify-center gap-2">
                                    <span class="material-symbols-outlined text-[16px] opacity-0 peer-checked:opacity-100 text-primary filled transition-opacity">check_circle</span>
                                    ${f.name}
                                </div>
                            </label>
                        </c:forEach>
                    </div>
                </section>

                <!-- Road Access -->
                <section>
                    <h3 class="text-base font-extrabold mb-3 flex items-center gap-2 text-slate-800 dark:text-white">
                        <span class="material-symbols-outlined text-primary">route</span> Road Access
                    </h3>
                    <div class="grid grid-cols-2 gap-3">
                        <c:forEach var="rt" items="${roadTypes}">
                            <label class="cursor-pointer">
                                <input type="radio" name="roadTypeId" value="${rt.itemId}" class="sr-only peer"/>
                                <div class="p-3 border-2 border-slate-200 dark:border-slate-700 rounded-xl text-sm font-bold text-center transition-all
                                            hover:border-primary/40 peer-checked:border-primary peer-checked:bg-primary/10 peer-checked:text-primary">
                                    ${rt.name}
                                </div>
                            </label>
                        </c:forEach>
                    </div>
                </section>
            </div>

            <div class="bg-slate-50 dark:bg-slate-800/50 px-8 py-5 flex justify-between items-center border-t border-slate-100 dark:border-slate-800">
                <a href="${pageContext.request.contextPath}/user/sell/step3" class="px-6 py-2.5 rounded-xl border border-slate-300 dark:border-slate-600 text-slate-700 dark:text-slate-300 font-bold hover:bg-slate-100 dark:hover:bg-slate-800 flex items-center gap-2 text-sm transition-all">
                    <span class="material-symbols-outlined text-[18px]">arrow_back</span> Back
                </a>
                <button type="submit" class="px-8 py-3 rounded-xl bg-primary hover:bg-primary-dark text-white font-bold shadow-md hover:shadow-xl flex items-center gap-2 text-sm transition-all">
                    Continue <span class="material-symbols-outlined text-[18px]">arrow_forward</span>
                </button>
            </div>
            </form>
        </div>
    </div>
</main>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp">
    <jsp:param name="activeTab" value="sell"/>
</jsp:include>
<script>
// Enable hidden featureName inputs when checked
document.querySelectorAll('input[name="featureId"]').forEach(function(cb){
    cb.addEventListener('change', function(){
        var hidden = this.parentElement.querySelector('.feature-name-hidden');
        hidden.disabled = !this.checked;
    });
});
</script>
</body>
</html>
