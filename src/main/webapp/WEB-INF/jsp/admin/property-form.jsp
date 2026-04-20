<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="isEdit" value="${not empty property}" />
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Admin - ${isEdit ? 'Edit Property' : 'Add Property'}</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen flex flex-col pb-20">
<jsp:include page="/WEB-INF/jsp/common/admin-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4">
    <div class="w-full max-w-[1000px] bg-white dark:bg-slate-900 rounded-2xl shadow-sm border border-slate-200 dark:border-slate-800 overflow-hidden">
        <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800 flex items-center justify-between">
            <div>
                <h1 class="text-xl font-bold text-slate-800 dark:text-white">${isEdit ? 'Edit Property' : 'Add New Property'}</h1>
                <p class="text-sm text-slate-500 dark:text-slate-400 mt-1">${isEdit ? 'Update property details below.' : 'Create a new property listing for a user.'}</p>
            </div>
            <a href="${pageContext.request.contextPath}/admin/properties" class="text-slate-400 hover:text-slate-600 transition-colors">
                <span class="material-symbols-outlined">close</span>
            </a>
        </div>
        
        <form action="${pageContext.request.contextPath}/admin/properties/form" method="post" id="propertyForm">
            <input type="hidden" name="_csrf" value="${_csrf}"/>
            <c:if test="${isEdit}">
                <input type="hidden" name="propertyId" value="${property.propertyId}" />
            </c:if>
            <div class="p-8 space-y-8">
                
                <!-- Section: Basic Details -->
                <section>
                    <h2 class="text-lg font-bold text-slate-800 dark:text-white mb-4 border-b border-slate-100 dark:border-slate-800 pb-2">Basic Details & Owner</h2>
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <div class="space-y-2">
                            <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Property Owner*</label>
                            <select name="userId" class="w-full rounded-xl border-slate-200 dark:bg-slate-800" required>
                                <option value="" disabled ${!isEdit ? 'selected' : ''}>Select Owner</option>
                                <c:forEach var="u" items="${users}">
                                    <option value="${u.userId}" ${isEdit && property.userId == u.userId ? 'selected' : ''}>${u.firstName} ${u.lastName} (${u.email})</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="space-y-2">
                            <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Status</label>
                            <select name="status" class="w-full rounded-xl border-slate-200 dark:bg-slate-800">
                                <option value="ACTIVE" ${property.status == 'ACTIVE' ? 'selected' : ''}>Active</option>
                                <option value="PENDING" ${property.status == 'PENDING' ? 'selected' : ''}>Pending</option>
                                <option value="SOLD" ${property.status == 'SOLD' ? 'selected' : ''}>Sold</option>
                                <option value="INACTIVE" ${property.status == 'INACTIVE' ? 'selected' : ''}>Inactive</option>
                            </select>
                        </div>
                        <div class="space-y-2">
                            <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Land Type*</label>
                            <select name="landTypeId" class="w-full rounded-xl border-slate-200 dark:bg-slate-800" required>
                                <option value="" disabled ${!isEdit ? 'selected' : ''}>Select Land Type</option>
                                <c:forEach var="landType" items="${landTypes}">
                                    <option value="${landType.itemId}" ${isEdit && property.landTypeId == landType.itemId ? 'selected' : ''}>${landType.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="space-y-2">
                            <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Property Title*</label>
                            <input type="text" name="propertyName" value="${property.propertyName}" class="w-full rounded-xl border-slate-200 dark:bg-slate-800 dark:border-slate-700 focus:ring-primary focus:border-primary" required />
                        </div>
                        <div class="space-y-2">
                            <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Survey/Gat Number</label>
                            <input type="text" name="surveyNumber" value="${property.surveyNumber}" class="w-full rounded-xl border-slate-200 dark:bg-slate-800 dark:border-slate-700 focus:ring-primary focus:border-primary" />
                        </div>
                        <div class="space-y-2 md:col-span-2">
                            <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Description</label>
                            <textarea name="description" rows="3" class="w-full rounded-xl border-slate-200 dark:bg-slate-800 dark:border-slate-700 focus:ring-primary focus:border-primary">${property.description}</textarea>
                        </div>
                    </div>
                </section>

                <!-- Section: Location -->
                <section>
                    <h2 class="text-lg font-bold text-slate-800 dark:text-white mb-4 border-b border-slate-100 dark:border-slate-800 pb-2">Location</h2>
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <div class="space-y-2">
                            <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">State*</label>
                            <select name="stateId" id="stateId" class="w-full rounded-xl border-slate-200 dark:bg-slate-800" onchange="loadDistricts(this.value)" required>
                                <option value="" disabled ${!isEdit ? 'selected' : ''}>Select State</option>
                                <c:forEach var="s" items="${states}">
                                    <option value="${s.itemId}" ${isEdit && property.stateId == s.itemId ? 'selected' : ''}>${s.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="space-y-2">
                            <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">District*</label>
                            <select name="districtId" id="districtId" class="w-full rounded-xl border-slate-200 dark:bg-slate-800" onchange="loadTalukas(this.value)" required>
                                <option value="" disabled ${!isEdit ? 'selected' : ''}>Select District</option>
                                <c:if test="${isEdit}"><option value="${property.districtId}" selected>${property.districtName}</option></c:if>
                            </select>
                        </div>
                        <div class="space-y-2">
                            <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Taluka*</label>
                            <select name="talukaId" id="talukaId" class="w-full rounded-xl border-slate-200 dark:bg-slate-800" onchange="loadVillages(this.value)" required>
                                <option value="" disabled ${!isEdit ? 'selected' : ''}>Select Taluka</option>
                                <c:if test="${isEdit}"><option value="${property.talukaId}" selected>${property.talukaName}</option></c:if>
                            </select>
                        </div>
                        <div class="space-y-2">
                            <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Village / Area*</label>
                            <select name="villageId" id="villageId" class="w-full rounded-xl border-slate-200 dark:bg-slate-800" required>
                                <option value="" disabled ${!isEdit ? 'selected' : ''}>Select Village</option>
                                <c:if test="${isEdit}"><option value="${property.villageId}" selected>${property.villageName}</option></c:if>
                            </select>
                        </div>
                    </div>
                </section>

                <!-- Section: Area & Pricing -->
                <section>
                    <h2 class="text-lg font-bold text-slate-800 dark:text-white mb-4 border-b border-slate-100 dark:border-slate-800 pb-2">Area & Pricing</h2>
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
                        <div class="space-y-2">
                            <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Currency</label>
                            <select name="currencyCode" id="adminCurrencyCode" class="w-full rounded-xl border-slate-200 dark:bg-slate-800" onchange="updateAdminCurrLabel()">
                                <option value="INR|₹" ${property.currencyCode == 'INR' || !isEdit ? 'selected' : ''}>🇮🇳 INR (₹)</option>
                                <option value="USD|$" ${property.currencyCode == 'USD' ? 'selected' : ''}>🇺🇸 USD ($)</option>
                                <option value="GBP|£" ${property.currencyCode == 'GBP' ? 'selected' : ''}>🇬🇧 GBP (£)</option>
                                <option value="EUR|€" ${property.currencyCode == 'EUR' ? 'selected' : ''}>🇪🇺 EUR (€)</option>
                                <option value="AED|د.إ" ${property.currencyCode == 'AED' ? 'selected' : ''}>🇦🇪 AED (د.إ)</option>
                                <option value="CAD|C$" ${property.currencyCode == 'CAD' ? 'selected' : ''}>🇨🇦 CAD (C$)</option>
                                <option value="AUD|A$" ${property.currencyCode == 'AUD' ? 'selected' : ''}>🇦🇺 AUD (A$)</option>
                            </select>
                        </div>
                        <div class="space-y-2">
                            <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Asking Price</label>
                            <input type="number" name="askingPrice" value="${isEdit ? property.askingPrice : ''}" step="1" min="0" class="w-full rounded-xl border-slate-200 dark:bg-slate-800 dark:border-slate-700 focus:ring-primary focus:border-primary" placeholder="Total asking price"/>
                        </div>
                    </div>
                    <div id="areasContainer" class="space-y-4">
                        <c:choose>
                            <c:when test="${isEdit && not empty property.areas}">
                                <c:forEach var="a" items="${property.areas}">
                                    <div class="area-row grid grid-cols-1 md:grid-cols-4 gap-4 items-end bg-slate-50 dark:bg-slate-800/50 p-4 rounded-xl border border-slate-100 dark:border-slate-700">
                                        <div class="space-y-2">
                                            <label class="block text-xs font-bold text-slate-700 dark:text-slate-400">Unit</label>
                                            <select name="unitId" class="w-full rounded-lg border-slate-200 dark:bg-slate-800 text-sm" required>
                                                <c:forEach var="u" items="${areaUnits}">
                                                    <option value="${u.itemId}" ${a.unitId == u.itemId ? 'selected' : ''}>${u.name}</option>
                                                </c:forEach>
                                            </select>
                                        </div>
                                        <div class="space-y-2">
                                            <label class="block text-xs font-bold text-slate-700 dark:text-slate-400">Total Area</label>
                                            <input type="number" step="0.01" name="areaValue" value="${a.areaValue}" class="w-full rounded-lg border-slate-200 dark:bg-slate-800 text-sm" required/>
                                        </div>
                                        <div class="space-y-2">
                                            <label class="block text-xs font-bold text-slate-700 dark:text-slate-400">Price Per Unit</label>
                                            <input type="number" step="0.01" name="pricePerUnit" value="${a.pricePerUnit}" class="w-full rounded-lg border-slate-200 dark:bg-slate-800 text-sm" required/>
                                        </div>
                                        <button type="button" class="px-4 py-2 text-red-500 hover:bg-red-50 dark:hover:bg-red-900/20 rounded-lg transition-colors border border-transparent font-medium" onclick="this.closest('.area-row').remove()">Remove</button>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <div class="area-row grid grid-cols-1 md:grid-cols-4 gap-4 items-end bg-slate-50 dark:bg-slate-800/50 p-4 rounded-xl border border-slate-100 dark:border-slate-700">
                                    <div class="space-y-2">
                                        <label class="block text-xs font-bold text-slate-700 dark:text-slate-400">Unit</label>
                                        <select name="unitId" class="w-full rounded-lg border-slate-200 dark:bg-slate-800 text-sm" required>
                                            <c:forEach var="u" items="${areaUnits}"><option value="${u.itemId}">${u.name}</option></c:forEach>
                                        </select>
                                    </div>
                                    <div class="space-y-2">
                                        <label class="block text-xs font-bold text-slate-700 dark:text-slate-400">Total Area</label>
                                        <input type="number" step="0.01" name="areaValue" class="w-full rounded-lg border-slate-200 dark:bg-slate-800 text-sm" required/>
                                    </div>
                                    <div class="space-y-2">
                                        <label class="block text-xs font-bold text-slate-700 dark:text-slate-400">Price Per Unit</label>
                                        <input type="number" step="0.01" name="pricePerUnit" class="w-full rounded-lg border-slate-200 dark:bg-slate-800 text-sm" required/>
                                    </div>
                                    <button type="button" class="px-4 py-2 text-red-500 hover:bg-red-50 dark:hover:bg-red-900/20 rounded-lg transition-colors border border-transparent font-medium" onclick="this.closest('.area-row').remove()">Remove</button>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <button type="button" onclick="addAreaRow()" class="mt-4 text-primary font-bold text-sm flex items-center gap-1 hover:underline">
                        <span class="material-symbols-outlined text-[18px]">add</span> Add Another Area Configuration
                    </button>
                </section>

                <!-- Section: Features -->
                <section>
                    <h2 class="text-lg font-bold text-slate-800 dark:text-white mb-4 border-b border-slate-100 dark:border-slate-800 pb-2">Features & Amenities</h2>
                    <div class="grid grid-cols-2 md:grid-cols-4 gap-4">
                        <c:forEach var="f" items="${features}">
                            <label class="flex items-center gap-3 cursor-pointer group">
                                <div class="relative flex items-center justify-center">
                                    <input type="checkbox" name="featureId" value="${f.itemId}" class="peer w-5 h-5 border-2 border-slate-300 dark:border-slate-600 rounded bg-transparent checked:bg-primary checked:border-primary transition-all cursor-pointer appearance-none" 
                                    <c:if test="${isEdit && fn:contains(property.featureNames, f.name)}">checked</c:if>
                                    />
                                    <span class="material-symbols-outlined text-white text-[16px] absolute opacity-0 peer-checked:opacity-100 pointer-events-none">check</span>
                                </div>
                                <span class="text-sm font-medium text-slate-700 dark:text-slate-300 group-hover:text-primary transition-colors">${f.name}</span>
                            </label>
                        </c:forEach>
                    </div>
                </section>
            </div>
            
            <div class="bg-slate-50 dark:bg-slate-800/50 px-8 py-5 flex justify-end gap-3 border-t border-slate-100 dark:border-slate-800">
                <a href="${pageContext.request.contextPath}/admin/properties" class="px-6 py-2.5 rounded-xl border border-slate-300 text-slate-700 font-bold hover:bg-slate-100 text-sm transition-colors">Cancel</a>
                <button type="submit" class="px-8 py-2.5 rounded-xl bg-primary hover:bg-primary-dark text-white font-bold shadow-md flex items-center gap-2 text-sm transition-transform active:scale-95">
                    <span class="material-symbols-outlined text-[18px]">${isEdit ? 'save' : 'add'}</span>
                    ${isEdit ? 'Save Changes' : 'Create Property'}
                </button>
            </div>
        </form>
    </div>
</main>
<jsp:include page="/WEB-INF/jsp/common/admin-bottomnav.jsp">
    <jsp:param name="activeTab" value="properties"/>
</jsp:include>
<script>
var ctx = '${pageContext.request.contextPath}';
function loadDistricts(stateId) {
    if(!stateId) return;
    fetch(ctx+'/api/location/districts?stateId='+stateId).then(r=>r.json()).then(data=>{
        var sel=document.getElementById('districtId');
        sel.innerHTML='<option value="" disabled selected>Select District</option>';
        data.forEach(d=>{sel.innerHTML+='<option value="'+d.id+'">'+d.name+'</option>';});
        document.getElementById('talukaId').innerHTML='<option value="" disabled selected>Select Taluka</option>';
        document.getElementById('villageId').innerHTML='<option value="" disabled selected>Select Village</option>';
    });
}
function loadTalukas(districtId) {
    if(!districtId) return;
    fetch(ctx+'/api/location/talukas?districtId='+districtId).then(r=>r.json()).then(data=>{
        var sel=document.getElementById('talukaId');
        sel.innerHTML='<option value="" disabled selected>Select Taluka</option>';
        data.forEach(d=>{sel.innerHTML+='<option value="'+d.id+'">'+d.name+'</option>';});
        document.getElementById('villageId').innerHTML='<option value="" disabled selected>Select Village</option>';
    });
}
function loadVillages(talukaId) {
    if(!talukaId) return;
    fetch(ctx+'/api/location/villages?talukaId='+talukaId).then(r=>r.json()).then(data=>{
        var sel=document.getElementById('villageId');
        sel.innerHTML='<option value="" disabled selected>Select Village</option>';
        data.forEach(d=>{sel.innerHTML+='<option value="'+d.id+'">'+d.name+'</option>';});
    });
}
function addAreaRow() {
    // Basic clone of the first list (if exists) or create new HTML
    const container = document.getElementById('areasContainer');
    const template = `
        <div class="area-row grid grid-cols-1 md:grid-cols-4 gap-4 items-end bg-slate-50 dark:bg-slate-800/50 p-4 rounded-xl border border-slate-100 dark:border-slate-700 mt-4">
            <div class="space-y-2">
                <label class="block text-xs font-bold text-slate-700 dark:text-slate-400">Unit</label>
                <select name="unitId" class="w-full rounded-lg border-slate-200 dark:bg-slate-800 text-sm" required>
                    <c:forEach var="u" items="${areaUnits}"><option value="${u.itemId}">${u.name}</option></c:forEach>
                </select>
            </div>
            <div class="space-y-2">
                <label class="block text-xs font-bold text-slate-700 dark:text-slate-400">Total Area</label>
                <input type="number" step="0.01" name="areaValue" class="w-full rounded-lg border-slate-200 dark:bg-slate-800 text-sm" required/>
            </div>
            <div class="space-y-2">
                <label class="block text-xs font-bold text-slate-700 dark:text-slate-400">Price Per Unit</label>
                <input type="number" step="0.01" name="pricePerUnit" class="w-full rounded-lg border-slate-200 dark:bg-slate-800 text-sm" required/>
            </div>
            <button type="button" class="px-4 py-2 text-red-500 hover:bg-red-50 dark:hover:bg-red-900/20 rounded-lg transition-colors border border-transparent font-medium" onclick="this.closest('.area-row').remove()">Remove</button>
        </div>
    `;
    container.insertAdjacentHTML('beforeend', template);
}
</script>
</body>
</html>
