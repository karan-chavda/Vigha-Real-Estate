<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<c:set var="p" value="${property}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - ${p.propertyName}</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-3xl">
    <a href="${pageContext.request.contextPath}/user/browse" class="inline-flex items-center gap-1 text-sm text-primary font-semibold mb-4 hover:underline">
        <span class="material-symbols-outlined text-lg">arrow_back</span> Back to Browse
    </a>

    <!-- Image Gallery -->
    <div class="rounded-2xl overflow-hidden mb-6 animate-fade-in relative">
        <c:choose>
            <c:when test="${not empty propertyImages}">
                <!-- Main Image -->
                <div class="h-64 md:h-80 relative bg-slate-200 dark:bg-slate-700 overflow-hidden">
                    <img id="mainImage" src="${pageContext.request.contextPath}/uploads/${propertyImages[0]}" class="w-full h-full object-cover transition-opacity duration-300" alt="${p.propertyName}"/>
                    <div class="absolute top-4 left-4 flex gap-2">
                        <span class="bg-primary text-white text-xs font-bold px-3 py-1 rounded-lg backdrop-blur-sm">${p.landTypeName}</span>
                        <span class="status-badge status-${p.status == 'ACTIVE' ? 'active' : 'pending'}">${p.status}</span>
                    </div>
                    <div class="absolute top-4 right-4 flex gap-2">
                        <button onclick="toggleFav(${p.propertyId}, this)" class="w-9 h-9 rounded-full bg-white/80 dark:bg-slate-800/80 backdrop-blur-sm flex items-center justify-center shadow-md hover:scale-110 transition-all">
                            <span class="material-symbols-outlined text-lg ${isFavorited ? 'filled text-red-500' : 'text-slate-500'}">favorite</span>
                        </button>
                    </div>
                    <div class="absolute bottom-4 right-4 bg-black/40 backdrop-blur-sm text-white text-xs px-3 py-1 rounded-lg flex items-center gap-1">
                        <span class="material-symbols-outlined text-[14px]">visibility</span> ${p.viewCount} views
                    </div>
                    <!-- Navigation arrows for multiple images -->
                    <c:if test="${propertyImages.size() > 1}">
                        <button onclick="prevImg()" class="absolute left-3 top-1/2 -translate-y-1/2 w-9 h-9 rounded-full bg-black/30 backdrop-blur-sm text-white flex items-center justify-center hover:bg-black/50 transition-all">
                            <span class="material-symbols-outlined text-xl">chevron_left</span>
                        </button>
                        <button onclick="nextImg()" class="absolute right-3 top-1/2 -translate-y-1/2 w-9 h-9 rounded-full bg-black/30 backdrop-blur-sm text-white flex items-center justify-center hover:bg-black/50 transition-all">
                            <span class="material-symbols-outlined text-xl">chevron_right</span>
                        </button>
                        <div class="absolute bottom-4 left-1/2 -translate-x-1/2 bg-black/40 backdrop-blur-sm text-white text-[10px] font-bold px-2.5 py-1 rounded-full">
                            <span id="imgIdx">1</span> / ${propertyImages.size()}
                        </div>
                    </c:if>
                </div>
                <!-- Thumbnail Strip -->
                <c:if test="${propertyImages.size() > 1}">
                <div class="flex gap-2 p-3 bg-white dark:bg-surface-dark overflow-x-auto">
                    <c:forEach var="img" items="${propertyImages}" varStatus="s">
                        <button onclick="showImg(${s.index})" class="flex-shrink-0 w-16 h-16 rounded-lg overflow-hidden border-2 transition-all ${s.index == 0 ? 'border-primary ring-2 ring-primary/20' : 'border-transparent hover:border-slate-300'}" data-thumb="${s.index}">
                            <img src="${pageContext.request.contextPath}/uploads/${img}" class="w-full h-full object-cover" alt=""/>
                        </button>
                    </c:forEach>
                </div>
                </c:if>
            </c:when>
            <c:otherwise>
                <div class="h-64 md:h-80 bg-gradient-to-br from-slate-200 to-slate-300 dark:from-slate-700 dark:to-slate-600 flex items-center justify-center relative">
                    <span class="material-symbols-outlined text-slate-400 text-7xl">landscape</span>
                    <div class="absolute top-4 left-4 flex gap-2">
                        <span class="bg-primary text-white text-xs font-bold px-3 py-1 rounded-lg">${p.landTypeName}</span>
                        <span class="status-badge status-${p.status == 'ACTIVE' ? 'active' : 'pending'}">${p.status}</span>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Property Details -->
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 mb-4 animate-slide-up">
        <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white">${p.propertyName}</h1>
        <p class="text-sm text-slate-500 mt-1 flex items-center gap-1">
            <span class="material-symbols-outlined text-[16px]">location_on</span>
            ${not empty p.villageName ? p.villageName : ''}<c:if test="${not empty p.talukaName}">, ${p.talukaName}</c:if><c:if test="${not empty p.districtName}">, ${p.districtName}</c:if><c:if test="${not empty p.stateName}">, ${p.stateName}</c:if>
        </p>
        <c:if test="${not empty p.surveyNumber}">
            <p class="text-xs text-slate-400 mt-1 flex items-center gap-1"><span class="material-symbols-outlined text-[14px]">tag</span>Survey No: ${p.surveyNumber}</p>
        </c:if>

        <c:if test="${not empty p.description}">
            <div class="mt-4 pt-4 border-t border-slate-100 dark:border-slate-700">
                <h3 class="text-sm font-bold text-slate-700 dark:text-slate-300 mb-2 flex items-center gap-1"><span class="material-symbols-outlined text-primary text-lg">description</span>Description</h3>
                <p class="text-sm text-slate-600 dark:text-slate-400 leading-relaxed">${p.description}</p>
            </div>
        </c:if>

        <!-- Owner + Contact -->
        <div class="mt-4 pt-4 border-t border-slate-100 dark:border-slate-700 flex items-center justify-between">
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 bg-gradient-to-br from-primary to-primary-light rounded-full flex items-center justify-center text-white font-bold text-sm">${p.ownerInitials}</div>
                <div>
                    <p class="font-bold text-sm text-slate-800 dark:text-white">${p.ownerName}</p>
                    <p class="text-xs text-slate-500">Property Owner</p>
                </div>
            </div>
            <div class="flex items-center gap-2">
                <c:if test="${p.userId != user.userId}">
                    <a href="${pageContext.request.contextPath}/user/chat/thread?with=${p.userId}" class="btn-primary text-sm">
                        <span class="material-symbols-outlined text-lg">chat</span> Chat
                    </a>
                </c:if>
            </div>
        </div>
    </div>

    <!-- Area & Pricing -->
    <c:if test="${not empty p.areas}">
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 mb-4 animate-slide-up" style="animation-delay:0.1s">
        <h3 class="text-base font-extrabold text-slate-800 dark:text-white mb-3 flex items-center gap-2">
            <span class="material-symbols-outlined text-primary filled">straighten</span> Area & Pricing
        </h3>
        <div class="space-y-3">
            <c:set var="grandTotal" value="0"/>
            <c:forEach var="area" items="${p.areas}">
                <div class="flex items-center justify-between p-3 bg-slate-50 dark:bg-slate-800/50 rounded-xl">
                    <div>
                        <p class="font-bold text-sm text-slate-700 dark:text-slate-200">${area.areaValue} ${area.unitName}</p>
                        <p class="text-xs text-slate-500">@ ₹<fmt:formatNumber value="${area.pricePerUnit}" pattern="#,##0"/> per ${area.unitName}</p>
                    </div>
                    <p class="font-extrabold text-primary">₹<fmt:formatNumber value="${area.totalPrice}" pattern="#,##,##0"/></p>
                </div>
                <c:set var="grandTotal" value="${grandTotal + area.totalPrice}"/>
            </c:forEach>
            <c:if test="${p.areas.size() > 1}">
                <div class="flex items-center justify-between p-3 bg-primary/5 border border-primary/20 rounded-xl">
                    <p class="font-extrabold text-sm text-slate-800 dark:text-white">Total Price</p>
                    <p class="font-extrabold text-lg text-primary">₹<fmt:formatNumber value="${grandTotal}" pattern="#,##,##0"/></p>
                </div>
            </c:if>
        </div>
    </div>
    </c:if>

    <!-- Features -->
    <c:if test="${not empty p.featureNames}">
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 mb-4 animate-slide-up" style="animation-delay:0.15s">
        <h3 class="text-base font-extrabold text-slate-800 dark:text-white mb-3 flex items-center gap-2">
            <span class="material-symbols-outlined text-primary filled">checklist</span> Features
        </h3>
        <div class="flex flex-wrap gap-2">
            <c:forEach var="feat" items="${p.featureNames}">
                <span class="bg-primary/10 text-primary px-3 py-1.5 rounded-lg text-xs font-bold flex items-center gap-1">
                    <span class="material-symbols-outlined text-[14px] filled">check_circle</span> ${feat}
                </span>
            </c:forEach>
        </div>
    </div>
    </c:if>

    <!-- Documents -->
    <c:if test="${not empty documents}">
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 mb-4 animate-slide-up" style="animation-delay:0.2s">
        <h3 class="text-base font-extrabold text-slate-800 dark:text-white mb-3 flex items-center gap-2">
            <span class="material-symbols-outlined text-primary filled">folder</span> Documents
        </h3>
        <div class="space-y-2">
            <c:forEach var="doc" items="${documents}">
                <a href="${pageContext.request.contextPath}/user/documents/download?id=${doc.documentId}" class="flex items-center gap-3 p-3 bg-slate-50 dark:bg-slate-800/50 rounded-xl hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors">
                    <span class="material-symbols-outlined text-primary text-2xl">${doc.fileIcon}</span>
                    <div class="flex-1 min-w-0">
                        <p class="text-sm font-bold text-slate-700 dark:text-slate-200 truncate">${doc.fileName}</p>
                        <p class="text-xs text-slate-500">${doc.formattedSize} &bull; ${doc.accessLevel}</p>
                    </div>
                    <span class="material-symbols-outlined text-slate-400">download</span>
                </a>
            </c:forEach>
        </div>
    </div>
    </c:if>

    <!-- Timestamp -->
    <div class="text-center text-xs text-slate-400 mt-4">
        Listed on <fmt:formatDate value="${p.createdAt}" pattern="MMM dd, yyyy 'at' hh:mm a"/>
        <c:if test="${p.updatedAt != null}"> &bull; Updated <fmt:formatDate value="${p.updatedAt}" pattern="MMM dd, yyyy"/></c:if>
    </div>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="browse"/></jsp:include>
<script>
<c:if test="${not empty propertyImages}">
var images = [<c:forEach var="img" items="${propertyImages}" varStatus="s">'${pageContext.request.contextPath}/uploads/${img}'<c:if test="${!s.last}">,</c:if></c:forEach>];
var currentIdx = 0;
function showImg(idx) {
    currentIdx = idx;
    document.getElementById('mainImage').src = images[idx];
    var idxEl = document.getElementById('imgIdx');
    if(idxEl) idxEl.textContent = idx + 1;
    document.querySelectorAll('[data-thumb]').forEach(function(t){
        if(parseInt(t.dataset.thumb) === idx) { t.classList.add('border-primary','ring-2','ring-primary/20'); t.classList.remove('border-transparent'); }
        else { t.classList.remove('border-primary','ring-2','ring-primary/20'); t.classList.add('border-transparent'); }
    });
}
function nextImg() { showImg((currentIdx + 1) % images.length); }
function prevImg() { showImg((currentIdx - 1 + images.length) % images.length); }
</c:if>
function toggleFav(propId, btn) {
    var icon = btn.querySelector('.material-symbols-outlined');
    var isFav = icon.classList.contains('filled');
    fetch('${pageContext.request.contextPath}/user/favorite', {
        method: 'POST', headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: 'propertyId=' + propId + '&action=' + (isFav ? 'remove' : 'add')
    }).then(function(r){return r.json()}).then(function(d){
        if (d.favorited) { icon.classList.add('filled','text-red-500'); icon.classList.remove('text-slate-500'); showToast('Added to favorites','success'); }
        else { icon.classList.remove('filled','text-red-500'); icon.classList.add('text-slate-500'); showToast('Removed from favorites','info'); }
    });
}
</script>
</body></html>
