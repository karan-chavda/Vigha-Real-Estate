<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Real Estate - Sell Property Step 1</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4 pb-24">
    <div class="w-full max-w-[800px] bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden animate-fade-in">
        <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800 flex items-center justify-between">
            <div>
                <h1 class="text-xl font-extrabold text-slate-800 dark:text-white">Step 1 of 4: Land Information</h1>
                <p class="text-sm text-slate-500 dark:text-slate-400 mt-0.5">Provide the basic details about your land</p>
            </div>
            <div class="w-12 h-12 rounded-xl bg-gradient-to-br from-primary/70 to-primary flex items-center justify-center text-white font-extrabold text-sm shadow-lg" style="background: conic-gradient(#0f766e 90deg, #e2e8f0 0deg); border-radius: 12px;">
                <span class="w-10 h-10 bg-white dark:bg-surface-dark rounded-[10px] flex items-center justify-center text-primary font-extrabold text-sm">1/4</span>
            </div>
        </div>
        <form action="${pageContext.request.contextPath}/user/sell/step1" method="post" id="step1Form" novalidate>
        <div class="p-8">
            <div class="space-y-5">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Type of Land <span class="text-red-500">*</span></label>
                        <select name="landTypeId" id="landTypeId" class="input-field" required>
                            <option value="" disabled selected>Select Land Type</option>
                            <c:forEach var="landType" items="${landTypes}">
                                <option value="${landType.itemId}">${landType.name}</option>
                            </c:forEach>
                        </select>
                        <span class="error-text" id="landTypeErr"></span>
                    </div>
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Property Name <span class="text-red-500">*</span></label>
                        <input name="propertyName" id="propertyName" class="input-field" placeholder="e.g. Green Valley Farm" required/>
                        <span class="error-text" id="propNameErr"></span>
                    </div>
                </div>
                <div>
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Survey Number</label>
                    <input name="surveyNumber" class="input-field" placeholder="e.g. 45/2A"/>
                </div>
                <div>
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Description</label>
                    <textarea name="description" class="input-field min-h-[120px] resize-y" placeholder="Describe key features of the property..." rows="4"></textarea>
                    <p class="text-xs text-slate-400 mt-1">A good description helps buyers find your property</p>
                </div>
            </div>
        </div>
        <div class="bg-white dark:bg-surface-dark px-8 py-5 flex justify-between items-center border-t border-slate-100 dark:border-slate-800">
            <a href="${pageContext.request.contextPath}/user/dashboard" class="text-sm text-slate-500 font-medium hover:text-slate-700 transition-colors flex items-center gap-1">
                <span class="material-symbols-outlined text-lg">close</span> Cancel
            </a>
            <button type="submit" class="px-8 py-2.5 rounded-xl bg-primary hover:bg-primary-dark text-white font-bold shadow-md hover:shadow-xl flex items-center gap-2 text-sm transition-all">
                Next Step <span class="material-symbols-outlined text-[18px]">arrow_forward</span>
            </button>
        </div>
        </form>
    </div>
</main>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp">
    <jsp:param name="activeTab" value="dashboard"/>
</jsp:include>
<script>
document.getElementById('step1Form').addEventListener('submit', function(e){
    var ok = true;
    var lt = document.getElementById('landTypeId');
    if (!lt.value) { document.getElementById('landTypeErr').textContent='Please select a land type'; document.getElementById('landTypeErr').classList.add('visible'); lt.classList.add('field-error'); ok=false; }
    else { document.getElementById('landTypeErr').classList.remove('visible'); lt.classList.remove('field-error'); lt.classList.add('field-success'); }
    var pn = document.getElementById('propertyName');
    if (!pn.value.trim()) { document.getElementById('propNameErr').textContent='Property name is required'; document.getElementById('propNameErr').classList.add('visible'); pn.classList.add('field-error'); ok=false; }
    else if (pn.value.trim().length < 3) { document.getElementById('propNameErr').textContent='Min 3 characters'; document.getElementById('propNameErr').classList.add('visible'); pn.classList.add('field-error'); ok=false; }
    else { document.getElementById('propNameErr').classList.remove('visible'); pn.classList.remove('field-error'); pn.classList.add('field-success'); }
    if (!ok) e.preventDefault();
});
</script>
</body>
</html>
