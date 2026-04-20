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
            ${p.locationDisplay}
        </p>
        <c:if test="${p.askingPrice > 0}">
            <p class="text-xl font-extrabold text-primary mt-2">${p.formattedPrice}
                <c:if test="${p.negotiable}"><span class="text-xs text-slate-400 font-normal ml-1">Negotiable</span></c:if>
            </p>
        </c:if>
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
                        <p class="text-xs text-slate-500">@ ${not empty p.currencySymbol ? p.currencySymbol : '₹'}<fmt:formatNumber value="${area.pricePerUnit}" pattern="#,##0"/> per ${area.unitName}</p>
                    </div>
                    <p class="font-extrabold text-primary">${not empty p.currencySymbol ? p.currencySymbol : '₹'}<fmt:formatNumber value="${area.totalPrice}" pattern="#,##,##0"/></p>
                </div>
                <c:set var="grandTotal" value="${grandTotal + area.totalPrice}"/>
            </c:forEach>
            <c:if test="${p.areas.size() > 1}">
                <div class="flex items-center justify-between p-3 bg-primary/5 border border-primary/20 rounded-xl">
                    <p class="font-extrabold text-sm text-slate-800 dark:text-white">Total Price</p>
                    <p class="font-extrabold text-lg text-primary">${not empty p.currencySymbol ? p.currencySymbol : '₹'}<fmt:formatNumber value="${grandTotal}" pattern="#,##,##0"/></p>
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

    <!-- ===== SHARE PROPERTY ===== -->
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 mb-4 animate-slide-up" style="animation-delay:0.25s">
        <h3 class="text-base font-extrabold text-slate-800 dark:text-white mb-3 flex items-center gap-2">
            <span class="material-symbols-outlined text-primary filled">share</span> Share Property
        </h3>
        <div class="flex flex-wrap gap-2">
            <button onclick="copyLink()" class="px-4 py-2 bg-slate-100 dark:bg-slate-800 text-slate-700 dark:text-slate-300 text-xs font-bold rounded-xl hover:bg-slate-200 flex items-center gap-1">
                <span class="material-symbols-outlined text-lg">link</span>Copy Link
            </button>
            <a href="https://wa.me/?text=Check out this property: ${p.propertyName} - ${p.locationDisplay}" target="_blank" class="px-4 py-2 bg-emerald-100 text-emerald-700 text-xs font-bold rounded-xl hover:bg-emerald-200 flex items-center gap-1">
                <span class="material-symbols-outlined text-lg">chat</span>WhatsApp
            </a>
            <a href="mailto:?subject=Check out this property on Vigha&body=Property: ${p.propertyName}%0ALocation: ${p.locationDisplay}%0APrice: ${p.formattedPrice}" class="px-4 py-2 bg-blue-100 text-blue-700 text-xs font-bold rounded-xl hover:bg-blue-200 flex items-center gap-1">
                <span class="material-symbols-outlined text-lg">mail</span>Email
            </a>
            <button onclick="window.print()" class="px-4 py-2 bg-violet-100 text-violet-700 text-xs font-bold rounded-xl hover:bg-violet-200 flex items-center gap-1">
                <span class="material-symbols-outlined text-lg">print</span>Print/PDF
            </button>
        </div>
    </div>

    <!-- ===== CONTACT OWNER / INQUIRY (for non-owners) ===== -->
    <c:if test="${p.userId != user.userId}">
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 mb-4 animate-slide-up" style="animation-delay:0.3s">
        <h3 class="text-base font-extrabold text-slate-800 dark:text-white mb-3 flex items-center gap-2">
            <span class="material-symbols-outlined text-primary filled">mail</span> Send Inquiry
        </h3>
        <form action="${pageContext.request.contextPath}/user/inquiries/send" method="post">
            <input type="hidden" name="_csrf" value="${_csrf}"/>
            <input type="hidden" name="propertyId" value="${p.propertyId}"/>
            <div class="mb-3">
                <textarea name="message" rows="3" required class="w-full input-primary" placeholder="I'm interested in this property. Please share more details..."></textarea>
            </div>
            <div class="flex gap-3 mb-3">
                <input type="tel" name="phone" class="flex-1 input-primary" placeholder="Your phone (optional)"/>
                <select name="inquiryType" class="input-primary">
                    <option value="GENERAL">General</option>
                    <option value="PRICING">Pricing</option>
                    <option value="VISIT">Site Visit</option>
                    <option value="DOCS">Documents</option>
                </select>
            </div>
            <button type="submit" class="w-full btn-primary">Send Inquiry</button>
        </form>
    </div>

    <!-- ===== SCHEDULE VISIT ===== -->
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 mb-4 animate-slide-up" style="animation-delay:0.35s">
        <h3 class="text-base font-extrabold text-slate-800 dark:text-white mb-3 flex items-center gap-2">
            <span class="material-symbols-outlined text-primary filled">event</span> Schedule Visit
        </h3>
        <form action="${pageContext.request.contextPath}/user/visits/schedule" method="post">
            <input type="hidden" name="_csrf" value="${_csrf}"/>
            <input type="hidden" name="propertyId" value="${p.propertyId}"/>
            <div class="grid grid-cols-2 gap-3 mb-3">
                <div>
                    <label class="text-xs font-bold text-slate-600 block mb-1">Preferred Date</label>
                    <input type="date" name="visitDate" required class="w-full input-primary" min="${java.time.LocalDate.now().plusDays(1)}"/>
                </div>
                <div>
                    <label class="text-xs font-bold text-slate-600 block mb-1">Time</label>
                    <select name="visitTime" class="w-full input-primary">
                        <option value="Morning (9-12)">Morning (9-12)</option>
                        <option value="Afternoon (12-3)">Afternoon (12-3)</option>
                        <option value="Evening (3-6)">Evening (3-6)</option>
                    </select>
                </div>
            </div>
            <textarea name="message" rows="2" class="w-full input-primary mb-3" placeholder="Any specific requests..."></textarea>
            <button type="submit" class="w-full btn-primary"><span class="material-symbols-outlined text-lg">event_available</span>Request Visit</button>
        </form>
    </div>

    <!-- ===== MAKE AN OFFER (Price Negotiation) ===== -->
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 mb-4 animate-slide-up" style="animation-delay:0.4s">
        <h3 class="text-base font-extrabold text-slate-800 dark:text-white mb-3 flex items-center gap-2">
            <span class="material-symbols-outlined text-primary filled">handshake</span> Make an Offer
        </h3>
        <form action="${pageContext.request.contextPath}/user/negotiations/start" method="post">
            <input type="hidden" name="_csrf" value="${_csrf}"/>
            <input type="hidden" name="propertyId" value="${p.propertyId}"/>
            <div class="mb-3">
                <label class="text-xs font-bold text-slate-600 block mb-1">Your Offer Amount (${not empty p.currencySymbol ? p.currencySymbol : '₹'})</label>
                <input type="number" name="amount" required class="w-full input-primary" placeholder="Enter your price offer"/>
            </div>
            <textarea name="message" rows="2" class="w-full input-primary mb-3" placeholder="Why this price? (optional)"></textarea>
            <button type="submit" class="w-full bg-blue-600 text-white font-bold py-3 rounded-xl hover:bg-blue-700 transition-all flex items-center justify-center gap-2">
                <span class="material-symbols-outlined text-lg">payments</span>Submit Offer
            </button>
        </form>
    </div>

    <!-- ===== REPORT PROPERTY ===== -->
    <div class="mb-4">
        <button onclick="document.getElementById('reportModal').classList.remove('hidden')" class="text-xs text-slate-400 hover:text-red-500 flex items-center gap-1 transition-colors">
            <span class="material-symbols-outlined text-sm">flag</span>Report this listing
        </button>
    </div>
    </c:if>

    <!-- ===== EMI CALCULATOR ===== -->
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 mb-4 animate-slide-up" style="animation-delay:0.45s">
        <h3 class="text-base font-extrabold text-slate-800 dark:text-white mb-3 flex items-center gap-2">
            <span class="material-symbols-outlined text-primary filled">calculate</span> EMI Calculator
        </h3>
        <div class="grid grid-cols-2 gap-3 mb-4">
            <div><label class="text-xs font-bold text-slate-600 block mb-1">Property Price (${not empty p.currencySymbol ? p.currencySymbol : '₹'})</label>
                <input type="number" id="emiPrice" class="w-full input-primary" value="${not empty p.areas ? p.areas[0].totalPrice : 0}"/></div>
            <div><label class="text-xs font-bold text-slate-600 block mb-1">Down Payment (%)</label>
                <input type="number" id="emiDown" class="w-full input-primary" value="20"/></div>
            <div><label class="text-xs font-bold text-slate-600 block mb-1">Interest Rate (%)</label>
                <input type="number" id="emiRate" class="w-full input-primary" value="8.5" step="0.1"/></div>
            <div><label class="text-xs font-bold text-slate-600 block mb-1">Tenure (Years)</label>
                <input type="number" id="emiTenure" class="w-full input-primary" value="15"/></div>
        </div>
        <button onclick="calcEMI()" class="w-full bg-amber-500 text-white font-bold py-2.5 rounded-xl hover:bg-amber-600 transition-all text-sm mb-4">Calculate EMI</button>
        <div id="emiResult" class="hidden bg-gradient-to-br from-primary/5 to-emerald-50 dark:from-primary/10 dark:to-emerald-900/10 rounded-2xl p-4">
            <div class="grid grid-cols-3 gap-3 text-center">
                <div><p class="text-lg font-extrabold text-primary" id="emiMonthly">-</p><p class="text-[10px] font-bold text-slate-500 uppercase">Monthly EMI</p></div>
                <div><p class="text-lg font-extrabold text-blue-600" id="emiTotal">-</p><p class="text-[10px] font-bold text-slate-500 uppercase">Total Amount</p></div>
                <div><p class="text-lg font-extrabold text-amber-600" id="emiInterest">-</p><p class="text-[10px] font-bold text-slate-500 uppercase">Total Interest</p></div>
            </div>
        </div>
    </div>

    <!-- Timestamp -->
    <div class="text-center text-xs text-slate-400 mt-4">
        Listed on <fmt:formatDate value="${p.createdAt}" pattern="MMM dd, yyyy 'at' hh:mm a"/>
        <c:if test="${p.updatedAt != null}"> &bull; Updated <fmt:formatDate value="${p.updatedAt}" pattern="MMM dd, yyyy"/></c:if>
    </div>
</main>
</div>

<!-- Report Modal -->
<div id="reportModal" class="fixed inset-0 bg-black/50 backdrop-blur-sm z-50 hidden flex items-center justify-center p-4">
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-2xl w-full max-w-sm p-6 animate-slide-up">
        <h3 class="text-lg font-extrabold text-slate-800 dark:text-white mb-4">Report Listing</h3>
        <form action="${pageContext.request.contextPath}/user/report" method="post">
            <input type="hidden" name="_csrf" value="${_csrf}"/>
            <input type="hidden" name="propertyId" value="${p.propertyId}"/>
            <div class="mb-3">
                <label class="text-xs font-bold text-slate-600 block mb-1">Reason</label>
                <select name="reason" required class="w-full input-primary">
                    <option value="FAKE">Fake listing</option>
                    <option value="WRONG_PRICE">Wrong price</option>
                    <option value="ALREADY_SOLD">Already sold</option>
                    <option value="DUPLICATE">Duplicate</option>
                    <option value="INAPPROPRIATE">Inappropriate content</option>
                    <option value="OTHER">Other</option>
                </select>
            </div>
            <textarea name="description" rows="3" class="w-full input-primary mb-4" placeholder="Describe the issue..."></textarea>
            <div class="flex gap-3">
                <button type="button" onclick="document.getElementById('reportModal').classList.add('hidden')" class="flex-1 px-4 py-2.5 bg-slate-100 text-slate-700 font-bold rounded-xl text-sm">Cancel</button>
                <button type="submit" class="flex-1 px-4 py-2.5 bg-red-500 text-white font-bold rounded-xl text-sm">Submit Report</button>
            </div>
        </form>
    </div>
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

function copyLink() {
    navigator.clipboard.writeText(window.location.href).then(function(){
        showToast('Link copied to clipboard!', 'success');
    });
}

function calcEMI() {
    var p = parseFloat(document.getElementById('emiPrice').value);
    var d = parseFloat(document.getElementById('emiDown').value) / 100;
    var r = parseFloat(document.getElementById('emiRate').value) / 100 / 12;
    var n = parseInt(document.getElementById('emiTenure').value) * 12;
    var loan = p * (1 - d);
    var emi = loan * r * Math.pow(1 + r, n) / (Math.pow(1 + r, n) - 1);
    var total = emi * n;
    var interest = total - loan;
    var sym = '${not empty p.currencySymbol ? p.currencySymbol : "₹"}';
    document.getElementById('emiMonthly').textContent = sym + Math.round(emi).toLocaleString('en-IN');
    document.getElementById('emiTotal').textContent = sym + Math.round(total).toLocaleString('en-IN');
    document.getElementById('emiInterest').textContent = sym + Math.round(interest).toLocaleString('en-IN');
    document.getElementById('emiResult').classList.remove('hidden');
}
</script>
</body></html>

