<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha — Edit Property</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4 pb-24">
    <div class="w-full max-w-[900px] animate-fade-in">
        <div class="flex items-center justify-between mb-6">
            <div>
                <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white">Edit Property</h1>
                <p class="text-sm text-slate-500 mt-0.5">Update your listing details</p>
            </div>
            <a href="${pageContext.request.contextPath}/user/my-properties/" class="px-4 py-2 rounded-xl border border-slate-300 dark:border-slate-600 text-slate-700 dark:text-slate-300 font-bold text-sm hover:bg-slate-100 dark:hover:bg-slate-800 flex items-center gap-2 transition-all">
                <span class="material-symbols-outlined text-[18px]">arrow_back</span> Back
            </a>
        </div>

        <form action="${pageContext.request.contextPath}/user/my-properties/edit" method="post" class="space-y-6">
            <input type="hidden" name="_csrf" value="${_csrf}"/>
            <input type="hidden" name="propertyId" value="${property.propertyId}"/>

            <!-- Basic Info -->
            <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6">
                <h2 class="text-base font-extrabold mb-4 flex items-center gap-2 text-slate-800 dark:text-white">
                    <span class="material-symbols-outlined text-primary">edit_note</span> Basic Information
                </h2>
                <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                    <div class="md:col-span-2">
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Property Title</label>
                        <input name="propertyName" class="input-field" value="${property.propertyName}" required/>
                    </div>
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Property Type</label>
                        <select name="landTypeId" class="input-field">
                            <c:forEach var="landType" items="${landTypes}">
                                <option value="${landType.itemId}" ${landType.itemId == property.landTypeId ? 'selected' : ''}>${landType.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Survey Number</label>
                        <input name="surveyNumber" class="input-field" value="${property.surveyNumber}"/>
                    </div>
                    <div class="md:col-span-2">
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Description</label>
                        <textarea name="description" class="input-field min-h-[120px] resize-y">${property.description}</textarea>
                    </div>
                </div>
            </div>

            <!-- Location -->
            <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6">
                <h2 class="text-base font-extrabold mb-4 flex items-center gap-2 text-slate-800 dark:text-white">
                    <span class="material-symbols-outlined text-primary">location_on</span> Location
                </h2>
                <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Country</label>
                        <select name="countryId" id="countryId" class="input-field" onchange="loadStates(this.value)">
                            <option value="">Select Country</option>
                            <c:forEach var="c" items="${countries}">
                                <option value="${c.itemId}" ${c.itemId == property.countryId ? 'selected' : ''}>${c.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">State / Province</label>
                        <select name="spId" id="spId" class="input-field" onchange="loadCities(this.value)">
                            <option value="">Select State</option>
                        </select>
                    </div>
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">City</label>
                        <select name="cityId" id="cityId" class="input-field" onchange="loadLocalities(this.value)">
                            <option value="">Select City</option>
                        </select>
                    </div>
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Locality</label>
                        <select name="localityId" id="localityId" class="input-field">
                            <option value="">Select Locality</option>
                        </select>
                    </div>
                    <div class="md:col-span-2">
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Address / Landmark</label>
                        <input name="addressLine" class="input-field" value="${property.addressLine}"/>
                    </div>
                </div>
            </div>

            <!-- Pricing -->
            <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6">
                <h2 class="text-base font-extrabold mb-4 flex items-center gap-2 text-slate-800 dark:text-white">
                    <span class="material-symbols-outlined text-primary">payments</span> Pricing
                </h2>
                <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Currency</label>
                        <select name="currencyCode" class="input-field">
                            <option value="INR|₹" ${property.currencyCode == 'INR' ? 'selected' : ''}>🇮🇳 INR (₹)</option>
                            <option value="USD|$" ${property.currencyCode == 'USD' ? 'selected' : ''}>🇺🇸 USD ($)</option>
                            <option value="GBP|£" ${property.currencyCode == 'GBP' ? 'selected' : ''}>🇬🇧 GBP (£)</option>
                            <option value="EUR|€" ${property.currencyCode == 'EUR' ? 'selected' : ''}>🇪🇺 EUR (€)</option>
                            <option value="AED|د.إ" ${property.currencyCode == 'AED' ? 'selected' : ''}>🇦🇪 AED (د.إ)</option>
                            <option value="CAD|C$" ${property.currencyCode == 'CAD' ? 'selected' : ''}>🇨🇦 CAD (C$)</option>
                            <option value="AUD|A$" ${property.currencyCode == 'AUD' ? 'selected' : ''}>🇦🇺 AUD (A$)</option>
                        </select>
                    </div>
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Asking Price</label>
                        <input type="number" name="askingPrice" class="input-field" value="${property.askingPrice}" step="1" min="0"/>
                    </div>
                    <div class="flex items-center gap-3">
                        <label class="relative inline-flex items-center cursor-pointer">
                            <input type="checkbox" name="negotiable" value="true" ${property.negotiable ? 'checked' : ''} class="sr-only peer"/>
                            <div class="w-11 h-6 bg-slate-300 peer-focus:ring-2 peer-focus:ring-primary/30 rounded-full peer
                                        peer-checked:after:translate-x-full after:content-[''] after:absolute after:top-0.5
                                        after:left-[2px] after:bg-white after:rounded-full after:h-5 after:w-5 after:transition-all
                                        peer-checked:bg-primary"></div>
                        </label>
                        <span class="text-sm font-bold text-slate-700 dark:text-slate-300">Price is negotiable</span>
                    </div>
                </div>
            </div>

            <!-- Features -->
            <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6">
                <h2 class="text-base font-extrabold mb-4 flex items-center gap-2 text-slate-800 dark:text-white">
                    <span class="material-symbols-outlined text-primary filled">stars</span> Features
                </h2>
                <div class="grid grid-cols-2 sm:grid-cols-3 gap-3">
                    <c:forEach var="f" items="${features}">
                        <label class="cursor-pointer">
                            <input type="checkbox" name="featureId" value="${f.itemId}" class="sr-only peer"
                                <c:forEach var="fid" items="${featureIds}">
                                    ${fid == f.itemId ? 'checked' : ''}
                                </c:forEach>
                            />
                            <div class="p-3 border-2 border-slate-200 dark:border-slate-700 rounded-xl text-sm font-bold text-center transition-all
                                        hover:border-primary/40 peer-checked:border-primary peer-checked:bg-primary/10 peer-checked:text-primary
                                        flex items-center justify-center gap-2">
                                <span class="material-symbols-outlined text-[16px] opacity-0 peer-checked:opacity-100 text-primary filled transition-opacity">check_circle</span>
                                ${f.name}
                            </div>
                        </label>
                    </c:forEach>
                </div>
            </div>

            <!-- Submit -->
            <div class="flex justify-end gap-3">
                <a href="${pageContext.request.contextPath}/user/my-properties/" class="px-6 py-3 rounded-xl border border-slate-300 dark:border-slate-600 text-slate-700 dark:text-slate-300 font-bold text-sm transition-all">Cancel</a>
                <button type="submit" class="px-8 py-3 rounded-xl bg-primary hover:bg-primary-dark text-white font-bold shadow-md hover:shadow-xl flex items-center gap-2 text-sm transition-all">
                    <span class="material-symbols-outlined text-[18px]">save</span> Save Changes
                </button>
            </div>
        </form>
    </div>
</main>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp">
    <jsp:param name="activeTab" value="dashboard"/>
</jsp:include>
<script>
var ctx = '${pageContext.request.contextPath}';
var initSpId = ${property.spId > 0 ? property.spId : 0};
var initCityId = ${property.cityId > 0 ? property.cityId : 0};
var initLocalityId = ${property.localityId > 0 ? property.localityId : 0};

function loadStates(countryId, preselect) {
    fetch(ctx+'/api/location/states?countryId='+countryId).then(r=>r.json()).then(data=>{
        var sel=document.getElementById('spId'); sel.innerHTML='<option value="">Select State</option>';
        data.forEach(d=>{sel.innerHTML+='<option value="'+d.id+'" '+(d.id==preselect?'selected':'')+'>'+d.name+'</option>';});
        if(preselect) loadCities(preselect, initCityId);
    });
}
function loadCities(spId, preselect) {
    fetch(ctx+'/api/location/cities?spId='+spId).then(r=>r.json()).then(data=>{
        var sel=document.getElementById('cityId'); sel.innerHTML='<option value="">Select City</option>';
        data.forEach(d=>{sel.innerHTML+='<option value="'+d.id+'" '+(d.id==preselect?'selected':'')+'>'+d.name+'</option>';});
        if(preselect) loadLocalities(preselect, initLocalityId);
    });
}
function loadLocalities(cityId, preselect) {
    fetch(ctx+'/api/location/localities?cityId='+cityId).then(r=>r.json()).then(data=>{
        var sel=document.getElementById('localityId'); sel.innerHTML='<option value="">Select Locality</option>';
        data.forEach(d=>{sel.innerHTML+='<option value="'+d.id+'" '+(d.id==preselect?'selected':'')+'>'+d.name+'</option>';});
    });
}
// Auto-load existing location hierarchy
<c:if test="${property.countryId > 0}">
loadStates(${property.countryId}, initSpId);
</c:if>
</script>
</body>
</html>
