<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha — List Your Property</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4 pb-24">
    <div class="w-full max-w-[800px] animate-fade-in">
        <!-- Progress Bar -->
        <div class="flex items-center gap-2 mb-8">
            <c:forEach var="i" begin="1" end="5">
                <div class="flex-1 h-1.5 rounded-full ${i == 1 ? 'bg-primary' : 'bg-slate-200 dark:bg-slate-700'}"></div>
            </c:forEach>
        </div>

        <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden">
            <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800">
                <p class="text-xs font-bold text-primary uppercase tracking-wider mb-1">Step 1 of 5</p>
                <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white">What type of property?</h1>
                <p class="text-sm text-slate-500 mt-1">Select the category that best describes your property</p>
            </div>
            <form action="${pageContext.request.contextPath}/user/sell/step1" method="post" id="step1Form" novalidate>
            <input type="hidden" name="_csrf" value="${_csrf}"/>
            <div class="p-8">
                <!-- Property Type Icons Grid -->
                <div class="grid grid-cols-2 sm:grid-cols-3 gap-4 mb-8" id="landTypeGrid">
                    <c:forEach var="landType" items="${landTypes}">
                        <label class="cursor-pointer group">
                            <input type="radio" name="landTypeId" value="${landType.itemId}" class="sr-only peer" required/>
                            <input type="hidden" name="landTypeName" value="${landType.name}" disabled/>
                            <div class="p-5 border-2 border-slate-200 dark:border-slate-700 rounded-2xl text-center transition-all
                                        hover:border-primary/40 hover:bg-primary/5 hover:shadow-md
                                        peer-checked:border-primary peer-checked:bg-primary/10 peer-checked:shadow-lg
                                        flex flex-col items-center gap-3">
                                <div class="w-14 h-14 rounded-xl bg-slate-100 dark:bg-slate-800 flex items-center justify-center
                                            peer-checked:bg-primary/20 transition-all group-hover:scale-110">
                                    <span class="material-symbols-outlined text-2xl text-slate-500 dark:text-slate-400
                                                 peer-checked:text-primary">${landType.name == 'Residential' ? 'home' :
                                                 landType.name == 'Commercial' ? 'storefront' :
                                                 landType.name == 'Agricultural' ? 'agriculture' :
                                                 landType.name == 'Industrial' ? 'factory' :
                                                 landType.name == 'Mixed Use' ? 'domain' : 'landscape'}</span>
                                </div>
                                <span class="text-sm font-bold text-slate-700 dark:text-slate-300">${landType.name}</span>
                            </div>
                        </label>
                    </c:forEach>
                </div>
                <span class="error-text" id="landTypeErr">Please select a property type</span>

                <!-- Property Name -->
                <div class="mt-6">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-2">Property Title <span class="text-red-500">*</span></label>
                    <input name="propertyName" id="propertyName" class="input-field text-lg" placeholder="e.g. Luxury 3BHK Villa in Bopal" required maxlength="200"/>
                    <div class="flex justify-between mt-1.5">
                        <span class="error-text" id="propNameErr"></span>
                        <span class="text-xs text-slate-400" id="titleCount">0/200</span>
                    </div>
                </div>

                <!-- Description -->
                <div class="mt-5">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-2">Description</label>
                    <textarea name="description" id="descField" class="input-field min-h-[140px] resize-y" placeholder="Describe the key highlights — nearby landmarks, condition, amenities..." rows="5" maxlength="2000"></textarea>
                    <div class="flex justify-between mt-1.5">
                        <p class="text-xs text-slate-400">A detailed description attracts 3× more inquiries</p>
                        <span class="text-xs text-slate-400" id="descCount">0/2000</span>
                    </div>
                </div>

                <!-- Survey Number (optional) -->
                <div class="mt-5">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-2">Survey / Plot Number <span class="text-xs text-slate-400">(optional)</span></label>
                    <input name="surveyNumber" class="input-field" placeholder="e.g. 45/2A"/>
                </div>
            </div>
            <div class="bg-slate-50 dark:bg-slate-800/50 px-8 py-5 flex justify-between items-center border-t border-slate-100 dark:border-slate-800">
                <a href="${pageContext.request.contextPath}/user/dashboard" class="text-sm text-slate-500 font-medium hover:text-slate-700 transition-colors flex items-center gap-1">
                    <span class="material-symbols-outlined text-lg">close</span> Cancel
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
    <jsp:param name="activeTab" value="dashboard"/>
</jsp:include>
<script>
// Character counters
document.getElementById('propertyName').addEventListener('input', function(){ document.getElementById('titleCount').textContent = this.value.length + '/200'; });
document.getElementById('descField').addEventListener('input', function(){ document.getElementById('descCount').textContent = this.value.length + '/2000'; });

// Enable hidden landTypeName when radio is checked
document.querySelectorAll('input[name="landTypeId"]').forEach(function(r){
    r.addEventListener('change', function(){
        document.querySelectorAll('input[name="landTypeName"]').forEach(function(h){ h.disabled = true; });
        this.parentElement.querySelector('input[name="landTypeName"]').disabled = false;
    });
});

// Validation
document.getElementById('step1Form').addEventListener('submit', function(e){
    var ok = true;
    var lt = document.querySelector('input[name="landTypeId"]:checked');
    if (!lt) { document.getElementById('landTypeErr').classList.add('visible'); ok = false; }
    else { document.getElementById('landTypeErr').classList.remove('visible'); }
    var pn = document.getElementById('propertyName');
    if (!pn.value.trim()) { document.getElementById('propNameErr').textContent='Property title is required'; document.getElementById('propNameErr').classList.add('visible'); pn.classList.add('field-error'); ok = false; }
    else if (pn.value.trim().length < 3) { document.getElementById('propNameErr').textContent='At least 3 characters'; document.getElementById('propNameErr').classList.add('visible'); pn.classList.add('field-error'); ok = false; }
    else { document.getElementById('propNameErr').classList.remove('visible'); pn.classList.remove('field-error'); }
    if (!ok) e.preventDefault();
});
</script>
</body>
</html>
