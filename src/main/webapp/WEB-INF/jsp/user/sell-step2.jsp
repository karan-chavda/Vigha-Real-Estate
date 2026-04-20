<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha — Property Location</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4 pb-24">
    <div class="w-full max-w-[800px] animate-fade-in">
        <!-- Progress Bar -->
        <div class="flex items-center gap-2 mb-8">
            <c:forEach var="i" begin="1" end="5">
                <div class="flex-1 h-1.5 rounded-full ${i <= 2 ? 'bg-primary' : 'bg-slate-200 dark:bg-slate-700'}"></div>
            </c:forEach>
        </div>

        <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden">
            <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800">
                <p class="text-xs font-bold text-primary uppercase tracking-wider mb-1">Step 2 of 5</p>
                <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white">Where is your property?</h1>
                <p class="text-sm text-slate-500 mt-1">Accurate location details help buyers find your listing</p>
            </div>
            <form action="${pageContext.request.contextPath}/user/sell/step2" method="post" id="step2Form">
            <input type="hidden" name="_csrf" value="${_csrf}"/>
            <div class="p-8">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                    <!-- Country -->
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-2">Country <span class="text-red-500">*</span></label>
                        <select name="countryId" id="countryId" class="input-field" onchange="loadStates(this.value)" required>
                            <option value="" disabled selected>🌍 Select Country</option>
                            <c:forEach var="c" items="${countries}">
                                <option value="${c.itemId}">${c.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <!-- State/Province -->
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-2">State / Province <span class="text-red-500">*</span></label>
                        <select name="spId" id="spId" class="input-field" onchange="loadCities(this.value)" required>
                            <option value="" disabled selected>Select State</option>
                        </select>
                    </div>
                    <!-- City -->
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-2">City <span class="text-red-500">*</span></label>
                        <select name="cityId" id="cityId" class="input-field" onchange="loadLocalities(this.value)" required>
                            <option value="" disabled selected>Select City</option>
                        </select>
                    </div>
                    <!-- Locality -->
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-2">Locality / Area</label>
                        <select name="localityId" id="localityId" class="input-field">
                            <option value="" selected>Select Locality (optional)</option>
                        </select>
                    </div>
                </div>

                <!-- Address Line -->
                <div class="mt-6">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-2">Address / Landmark</label>
                    <input name="addressLine" id="addressLine" class="input-field" placeholder="e.g. Near SG Highway, behind XYZ Mall" maxlength="300"/>
                    <p class="text-xs text-slate-400 mt-1">Optional — helps buyers navigate to the property</p>
                </div>

                <!-- Info banner -->
                <div class="flex items-start gap-3 p-4 bg-primary/5 rounded-xl border border-primary/10 mt-6">
                    <span class="material-symbols-outlined text-primary">public</span>
                    <div>
                        <p class="text-sm font-bold text-slate-800 dark:text-slate-200">Can't find your city?</p>
                        <p class="text-xs text-slate-500">Use the Address field above to type the exact location manually.</p>
                    </div>
                </div>
            </div>

            <!-- Hidden fields to carry display names to servlet for preview -->
            <input type="hidden" name="countryName" id="countryNameH"/>
            <input type="hidden" name="spName" id="spNameH"/>
            <input type="hidden" name="cityName" id="cityNameH"/>
            <input type="hidden" name="localityName" id="localityNameH"/>

            <div class="bg-slate-50 dark:bg-slate-800/50 px-8 py-5 flex justify-between items-center border-t border-slate-100 dark:border-slate-800">
                <a href="${pageContext.request.contextPath}/user/sell/step1" class="px-6 py-2.5 rounded-xl border border-slate-300 dark:border-slate-600 text-slate-700 dark:text-slate-300 font-bold hover:bg-slate-100 dark:hover:bg-slate-800 flex items-center gap-2 text-sm transition-all">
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
var ctx = '${pageContext.request.contextPath}';
function loadStates(countryId) {
    fetch(ctx+'/api/location/states?countryId='+countryId).then(r=>r.json()).then(data=>{
        var sel=document.getElementById('spId');
        sel.innerHTML='<option value="" disabled selected>Select State</option>';
        data.forEach(d=>{sel.innerHTML+='<option value="'+d.id+'">'+d.name+'</option>';});
        document.getElementById('cityId').innerHTML='<option value="" disabled selected>Select City</option>';
        document.getElementById('localityId').innerHTML='<option value="" selected>Select Locality (optional)</option>';
    });
}
function loadCities(spId) {
    fetch(ctx+'/api/location/cities?spId='+spId).then(r=>r.json()).then(data=>{
        var sel=document.getElementById('cityId');
        sel.innerHTML='<option value="" disabled selected>Select City</option>';
        data.forEach(d=>{sel.innerHTML+='<option value="'+d.id+'">'+d.name+'</option>';});
        document.getElementById('localityId').innerHTML='<option value="" selected>Select Locality (optional)</option>';
    });
}
function loadLocalities(cityId) {
    fetch(ctx+'/api/location/localities?cityId='+cityId).then(r=>r.json()).then(data=>{
        var sel=document.getElementById('localityId');
        sel.innerHTML='<option value="" selected>Select Locality (optional)</option>';
        data.forEach(d=>{sel.innerHTML+='<option value="'+d.id+'">'+d.name+'</option>';});
    });
}
// Set hidden name fields before submit
document.getElementById('step2Form').addEventListener('submit', function(){
    var cs = document.getElementById('countryId'); document.getElementById('countryNameH').value = cs.options[cs.selectedIndex] ? cs.options[cs.selectedIndex].text : '';
    var ss = document.getElementById('spId'); document.getElementById('spNameH').value = ss.options[ss.selectedIndex] ? ss.options[ss.selectedIndex].text : '';
    var ci = document.getElementById('cityId'); document.getElementById('cityNameH').value = ci.options[ci.selectedIndex] ? ci.options[ci.selectedIndex].text : '';
    var lo = document.getElementById('localityId'); document.getElementById('localityNameH').value = lo.options[lo.selectedIndex] ? lo.options[lo.selectedIndex].text : '';
});
</script>
</body>
</html>
