<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - My Properties</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-5xl">
    <!-- Header -->
    <div class="flex items-center justify-between mb-6 animate-fade-in">
        <div>
            <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white flex items-center gap-2">
                <span class="material-symbols-outlined text-primary text-2xl filled">home_work</span>My Properties
            </h1>
            <p class="text-sm text-slate-500 mt-1">${properties.size()} total listings</p>
        </div>
        <div class="flex items-center gap-2">
            <a href="${pageContext.request.contextPath}/user/export/my-properties" class="px-3 py-2 bg-white dark:bg-surface-dark border border-slate-200 dark:border-slate-700 rounded-xl text-xs font-bold text-slate-600 hover:border-primary/50 flex items-center gap-1 transition-all">
                <span class="material-symbols-outlined text-sm">download</span>Export CSV
            </a>
            <a href="${pageContext.request.contextPath}/user/sell/step1" class="btn-primary text-sm">
                <span class="material-symbols-outlined text-lg">add_home</span>List Property
            </a>
        </div>
    </div>

    <!-- Flash Message -->
    <c:if test="${not empty sessionScope.flash}">
        <div class="mb-4 p-3 bg-primary/10 border border-primary/20 rounded-xl text-sm font-medium text-primary flex items-center gap-2 animate-fade-in">
            <span class="material-symbols-outlined text-lg">check_circle</span>${sessionScope.flash}
        </div>
        <c:remove var="flash" scope="session"/>
    </c:if>

    <!-- Stats Bar -->
    <div class="grid grid-cols-2 md:grid-cols-4 gap-3 mb-6 animate-slide-up">
        <div class="bg-white dark:bg-surface-dark rounded-2xl p-4 shadow-sm border border-slate-100 dark:border-slate-700 text-center">
            <span class="text-2xl font-extrabold text-emerald-600">${activeCount}</span>
            <p class="text-[10px] font-bold text-slate-500 uppercase mt-1">Active</p>
        </div>
        <div class="bg-white dark:bg-surface-dark rounded-2xl p-4 shadow-sm border border-slate-100 dark:border-slate-700 text-center">
            <span class="text-2xl font-extrabold text-amber-600">${inactiveCount}</span>
            <p class="text-[10px] font-bold text-slate-500 uppercase mt-1">Inactive</p>
        </div>
        <div class="bg-white dark:bg-surface-dark rounded-2xl p-4 shadow-sm border border-slate-100 dark:border-slate-700 text-center">
            <span class="text-2xl font-extrabold text-blue-600">${soldCount}</span>
            <p class="text-[10px] font-bold text-slate-500 uppercase mt-1">Sold</p>
        </div>
        <div class="bg-white dark:bg-surface-dark rounded-2xl p-4 shadow-sm border border-slate-100 dark:border-slate-700 text-center">
            <span class="text-2xl font-extrabold text-primary">${totalViews}</span>
            <p class="text-[10px] font-bold text-slate-500 uppercase mt-1">Total Views</p>
        </div>
    </div>

    <!-- Bulk Actions Bar -->
    <div id="bulkBar" class="hidden mb-4 p-3 bg-primary/5 border border-primary/20 rounded-xl flex items-center justify-between animate-fade-in">
        <span class="text-sm font-bold text-primary"><span id="selectedCount">0</span> selected</span>
        <div class="flex items-center gap-2">
            <button onclick="bulkAction('SOLD')" class="px-3 py-1.5 bg-blue-600 text-white text-xs font-bold rounded-lg">Mark Sold</button>
            <button onclick="bulkAction('INACTIVE')" class="px-3 py-1.5 bg-amber-500 text-white text-xs font-bold rounded-lg">Deactivate</button>
            <button onclick="bulkAction('ACTIVE')" class="px-3 py-1.5 bg-emerald-600 text-white text-xs font-bold rounded-lg">Activate</button>
            <button onclick="bulkDelete()" class="px-3 py-1.5 bg-red-500 text-white text-xs font-bold rounded-lg">Delete</button>
        </div>
    </div>

    <!-- Properties List -->
    <c:choose>
        <c:when test="${not empty properties}">
            <div class="space-y-3">
                <c:forEach var="p" items="${properties}">
                    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden card-hover animate-slide-up" id="prop-${p.propertyId}">
                        <div class="flex items-stretch">
                            <!-- Checkbox + Image -->
                            <div class="flex items-center px-3">
                                <input type="checkbox" class="prop-checkbox rounded text-primary" value="${p.propertyId}" onchange="updateBulkBar()"/>
                            </div>
                            <a href="${pageContext.request.contextPath}/user/browse/view?id=${p.propertyId}" class="w-28 md:w-36 flex-shrink-0">
                                <div class="h-full bg-gradient-to-br from-slate-200 to-slate-300 dark:from-slate-700 dark:to-slate-600 flex items-center justify-center overflow-hidden">
                                    <c:choose>
                                        <c:when test="${not empty p.imagePaths}"><img src="${pageContext.request.contextPath}/uploads/${p.imagePaths[0]}" class="w-full h-full object-cover" alt=""/></c:when>
                                        <c:otherwise><span class="material-symbols-outlined text-slate-400 text-3xl">landscape</span></c:otherwise>
                                    </c:choose>
                                </div>
                            </a>

                            <!-- Info -->
                            <div class="flex-1 p-4 min-w-0">
                                <div class="flex items-start justify-between gap-2">
                                    <div class="min-w-0">
                                        <h3 class="font-bold text-slate-800 dark:text-white truncate">${p.propertyName}</h3>
                                        <p class="text-xs text-slate-500 mt-0.5 flex items-center gap-1">
                                            <span class="material-symbols-outlined text-[14px]">location_on</span>
                                            ${p.locationDisplay}
                                        </p>
                                    </div>
                                    <c:choose>
                                        <c:when test="${p.status == 'ACTIVE'}"><span class="status-badge status-active text-[10px] flex-shrink-0">Active</span></c:when>
                                        <c:when test="${p.status == 'SOLD'}"><span class="px-2.5 py-0.5 bg-blue-100 text-blue-700 text-[10px] font-bold rounded-full flex-shrink-0">Sold</span></c:when>
                                        <c:when test="${p.status == 'INACTIVE'}"><span class="px-2.5 py-0.5 bg-amber-100 text-amber-700 text-[10px] font-bold rounded-full flex-shrink-0">Inactive</span></c:when>
                                        <c:when test="${p.status == 'PENDING_REVIEW'}"><span class="px-2.5 py-0.5 bg-violet-100 text-violet-700 text-[10px] font-bold rounded-full flex-shrink-0">Pending Review</span></c:when>
                                        <c:otherwise><span class="px-2.5 py-0.5 bg-slate-100 text-slate-600 text-[10px] font-bold rounded-full flex-shrink-0">${p.status}</span></c:otherwise>
                                    </c:choose>
                                </div>

                                <div class="flex items-center gap-3 mt-2 text-xs text-slate-500">
                                    <span class="font-extrabold text-primary text-sm">${p.formattedPrice}</span>
                                    <span class="flex items-center gap-0.5"><span class="material-symbols-outlined text-[14px]">visibility</span>${p.viewCount} views</span>
                                    <span class="flex items-center gap-0.5"><span class="material-symbols-outlined text-[14px]">calendar_today</span><fmt:formatDate value="${p.createdAt}" pattern="MMM dd, yyyy"/></span>
                                </div>

                                <!-- Action Buttons -->
                                <div class="flex items-center gap-2 mt-3 flex-wrap">
                                    <a href="${pageContext.request.contextPath}/user/my-properties/edit?id=${p.propertyId}" class="px-3 py-1.5 bg-primary/10 text-primary text-xs font-bold rounded-lg hover:bg-primary/20 transition-all flex items-center gap-1">
                                        <span class="material-symbols-outlined text-[14px]">edit</span>Edit
                                    </a>
                                    <a href="${pageContext.request.contextPath}/user/documents/manage?propertyId=${p.propertyId}" class="px-3 py-1.5 bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-400 text-xs font-bold rounded-lg hover:bg-slate-200 transition-all flex items-center gap-1">
                                        <span class="material-symbols-outlined text-[14px]">folder</span>Docs
                                    </a>
                                    <a href="${pageContext.request.contextPath}/user/my-properties/analytics?id=${p.propertyId}" class="px-3 py-1.5 bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-400 text-xs font-bold rounded-lg hover:bg-slate-200 transition-all flex items-center gap-1">
                                        <span class="material-symbols-outlined text-[14px]">analytics</span>Stats
                                    </a>

                                    <!-- Status Change Buttons -->
                                    <c:if test="${p.status == 'ACTIVE'}">
                                        <button onclick="changeStatus(${p.propertyId},'SOLD')" class="px-3 py-1.5 bg-blue-50 text-blue-600 text-xs font-bold rounded-lg hover:bg-blue-100 transition-all flex items-center gap-1">
                                            <span class="material-symbols-outlined text-[14px]">sell</span>Mark Sold
                                        </button>
                                        <button onclick="changeStatus(${p.propertyId},'INACTIVE')" class="px-3 py-1.5 bg-amber-50 text-amber-600 text-xs font-bold rounded-lg hover:bg-amber-100 transition-all flex items-center gap-1">
                                            <span class="material-symbols-outlined text-[14px]">pause_circle</span>Deactivate
                                        </button>
                                    </c:if>
                                    <c:if test="${p.status == 'INACTIVE'}">
                                        <button onclick="changeStatus(${p.propertyId},'ACTIVE')" class="px-3 py-1.5 bg-emerald-50 text-emerald-600 text-xs font-bold rounded-lg hover:bg-emerald-100 transition-all flex items-center gap-1">
                                            <span class="material-symbols-outlined text-[14px]">play_circle</span>Activate
                                        </button>
                                    </c:if>

                                    <button onclick="confirmDelete(${p.propertyId},'${p.propertyName}')" class="px-3 py-1.5 bg-red-50 text-red-500 text-xs font-bold rounded-lg hover:bg-red-100 transition-all flex items-center gap-1 ml-auto">
                                        <span class="material-symbols-outlined text-[14px]">delete</span>Delete
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="flex flex-col items-center justify-center py-20 text-center animate-fade-in">
                <div class="w-20 h-20 bg-slate-100 dark:bg-slate-800 rounded-3xl flex items-center justify-center mb-4">
                    <span class="material-symbols-outlined text-slate-300 text-5xl">real_estate_agent</span>
                </div>
                <h3 class="text-lg font-bold text-slate-700 dark:text-slate-300">No properties yet</h3>
                <p class="text-sm text-slate-500 mt-1">Start listing properties to see them here</p>
                <a href="${pageContext.request.contextPath}/user/sell/step1" class="mt-4 btn-primary text-sm"><span class="material-symbols-outlined text-lg">add_home</span>List Your First Property</a>
            </div>
        </c:otherwise>
    </c:choose>
</main>
</div>

<!-- Delete Confirmation Modal -->
<div id="deleteModal" class="fixed inset-0 bg-black/50 backdrop-blur-sm z-50 hidden flex items-center justify-center p-4">
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-2xl w-full max-w-sm p-6 animate-slide-up">
        <div class="w-14 h-14 bg-red-100 dark:bg-red-900/20 rounded-2xl flex items-center justify-center mx-auto mb-4">
            <span class="material-symbols-outlined text-red-500 text-3xl">warning</span>
        </div>
        <h3 class="text-lg font-extrabold text-center text-slate-800 dark:text-white">Delete Property</h3>
        <p class="text-sm text-slate-500 text-center mt-2">Are you sure you want to delete "<span id="deletePropertyName" class="font-bold text-slate-700 dark:text-slate-300"></span>"? This action cannot be undone.</p>
        <div class="flex gap-3 mt-6">
            <button onclick="closeDeleteModal()" class="flex-1 px-4 py-2.5 bg-slate-100 dark:bg-slate-800 text-slate-700 dark:text-slate-300 font-bold rounded-xl hover:bg-slate-200 transition-all text-sm">Cancel</button>
            <button id="confirmDeleteBtn" onclick="executeDelete()" class="flex-1 px-4 py-2.5 bg-red-500 text-white font-bold rounded-xl hover:bg-red-600 transition-all text-sm flex items-center justify-center gap-1">
                <span class="material-symbols-outlined text-lg">delete</span>Delete
            </button>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="profile"/></jsp:include>
<script>
var ctx = '${pageContext.request.contextPath}';
var deletePropertyId = 0;

function confirmDelete(id, name) {
    deletePropertyId = id;
    document.getElementById('deletePropertyName').textContent = name;
    document.getElementById('deleteModal').classList.remove('hidden');
}
function closeDeleteModal() {
    document.getElementById('deleteModal').classList.add('hidden');
}
function executeDelete() {
    fetch(ctx + '/user/my-properties/delete', {
        method: 'POST',
        headers: {'Content-Type': 'application/x-www-form-urlencoded', 'X-Requested-With': 'XMLHttpRequest'},
        body: 'propertyId=' + deletePropertyId
    }).then(function(r){return r.json()}).then(function(d){
        if(d.success) {
            document.getElementById('prop-' + deletePropertyId).remove();
            closeDeleteModal();
            showToast('Property deleted successfully', 'success');
        } else {
            showToast('Failed to delete: ' + (d.error || 'Unknown error'), 'error');
        }
    });
}
function changeStatus(id, status) {
    fetch(ctx + '/user/my-properties/status', {
        method: 'POST',
        headers: {'Content-Type': 'application/x-www-form-urlencoded', 'X-Requested-With': 'XMLHttpRequest'},
        body: 'propertyId=' + id + '&status=' + status
    }).then(function(r){return r.json()}).then(function(d){
        if(d.success) { location.reload(); }
        else { showToast('Failed to update status', 'error'); }
    });
}
function updateBulkBar() {
    var cbs = document.querySelectorAll('.prop-checkbox:checked');
    var bar = document.getElementById('bulkBar');
    document.getElementById('selectedCount').textContent = cbs.length;
    if(cbs.length > 0) bar.classList.remove('hidden');
    else bar.classList.add('hidden');
}
function getSelectedIds() {
    var ids = [];
    document.querySelectorAll('.prop-checkbox:checked').forEach(function(cb){ ids.push(cb.value); });
    return ids;
}
function bulkAction(status) {
    var ids = getSelectedIds();
    if(ids.length === 0) return;
    var form = document.createElement('form');
    form.method = 'POST';
    form.action = ctx + '/user/my-properties/bulk-status';
    ids.forEach(function(id){ var inp = document.createElement('input'); inp.name='propertyIds'; inp.value=id; form.appendChild(inp); });
    var s = document.createElement('input'); s.name='status'; s.value=status; form.appendChild(s);
    document.body.appendChild(form);
    form.submit();
}
function bulkDelete() {
    var ids = getSelectedIds();
    if(ids.length === 0) return;
    if(!confirm('Delete ' + ids.length + ' selected properties? This cannot be undone.')) return;
    var form = document.createElement('form');
    form.method = 'POST';
    form.action = ctx + '/user/my-properties/bulk-delete';
    ids.forEach(function(id){ var inp = document.createElement('input'); inp.name='propertyIds'; inp.value=id; form.appendChild(inp); });
    document.body.appendChild(form);
    form.submit();
}
</script>
</body></html>
