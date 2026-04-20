<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Vigha — Pricing</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4 pb-24">
    <div class="w-full max-w-[800px] animate-fade-in">
        <div class="flex items-center gap-2 mb-8">
            <c:forEach var="i" begin="1" end="5">
                <div class="flex-1 h-1.5 rounded-full ${i <= 3 ? 'bg-primary' : 'bg-slate-200 dark:bg-slate-700'}"></div>
            </c:forEach>
        </div>

        <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden">
            <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800">
                <p class="text-xs font-bold text-primary uppercase tracking-wider mb-1">Step 3 of 5</p>
                <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white">Set your price</h1>
                <p class="text-sm text-slate-500 mt-1">Choose currency and enter your asking price</p>
            </div>
            <form action="${pageContext.request.contextPath}/user/sell/step3" method="post" id="step3Form">
            <input type="hidden" name="_csrf" value="${_csrf}"/>
            <div class="p-8 space-y-6">
                <!-- Currency Selector -->
                <div>
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-2">Currency</label>
                    <select name="currencyCode" id="currencyCode" class="input-field" onchange="updateSymbol()">
                        <option value="INR|₹" selected>🇮🇳 INR — Indian Rupee (₹)</option>
                        <option value="USD|$">🇺🇸 USD — US Dollar ($)</option>
                        <option value="GBP|£">🇬🇧 GBP — British Pound (£)</option>
                        <option value="EUR|€">🇪🇺 EUR — Euro (€)</option>
                        <option value="AED|د.إ">🇦🇪 AED — UAE Dirham (د.إ)</option>
                        <option value="CAD|C$">🇨🇦 CAD — Canadian Dollar (C$)</option>
                        <option value="AUD|A$">🇦🇺 AUD — Australian Dollar (A$)</option>
                        <option value="SGD|S$">🇸🇬 SGD — Singapore Dollar (S$)</option>
                        <option value="SAR|﷼">🇸🇦 SAR — Saudi Riyal (﷼)</option>
                        <option value="QAR|﷼">🇶🇦 QAR — Qatari Riyal (﷼)</option>
                        <option value="MYR|RM">🇲🇾 MYR — Malaysian Ringgit (RM)</option>
                        <option value="ZAR|R">🇿🇦 ZAR — South African Rand (R)</option>
                        <option value="NPR|रू">🇳🇵 NPR — Nepalese Rupee (रू)</option>
                        <option value="LKR|Rs">🇱🇰 LKR — Sri Lankan Rupee (Rs)</option>
                        <option value="JPY|¥">🇯🇵 JPY — Japanese Yen (¥)</option>
                        <option value="THB|฿">🇹🇭 THB — Thai Baht (฿)</option>
                    </select>
                </div>

                <!-- Asking Price -->
                <div>
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-2">Asking Price <span class="text-red-500">*</span></label>
                    <div class="relative">
                        <span class="absolute left-4 top-1/2 -translate-y-1/2 text-lg font-bold text-primary" id="currSymbol">₹</span>
                        <input type="number" name="askingPrice" id="askingPrice" step="1" min="0"
                            class="input-field text-xl font-bold pl-10" placeholder="e.g. 5000000" required
                            oninput="formatPrice(this.value)"/>
                    </div>
                    <div class="mt-2 p-3 bg-primary/5 rounded-xl border border-primary/10">
                        <p class="text-sm font-bold text-primary" id="pricePreview">Enter a price to see formatted value</p>
                    </div>
                    <span class="error-text" id="priceErr"></span>
                </div>

                <!-- Negotiable Toggle -->
                <div class="flex items-center gap-3 p-4 bg-slate-50 dark:bg-slate-800 rounded-xl">
                    <label class="relative inline-flex items-center cursor-pointer">
                        <input type="checkbox" name="negotiable" value="true" checked class="sr-only peer"/>
                        <div class="w-11 h-6 bg-slate-300 peer-focus:ring-2 peer-focus:ring-primary/30 rounded-full peer
                                    peer-checked:after:translate-x-full after:content-[''] after:absolute after:top-0.5
                                    after:left-[2px] after:bg-white after:rounded-full after:h-5 after:w-5 after:transition-all
                                    peer-checked:bg-primary"></div>
                    </label>
                    <div>
                        <p class="text-sm font-bold text-slate-700 dark:text-slate-300">Price is negotiable</p>
                        <p class="text-xs text-slate-500">Buyers can send offers below your asking price</p>
                    </div>
                </div>

                <!-- Optional Area -->
                <div class="border-t border-slate-100 dark:border-slate-800 pt-6">
                    <p class="text-sm font-bold text-slate-700 dark:text-slate-300 mb-3">Property Size <span class="text-xs text-slate-400">(optional)</span></p>
                    <div class="flex gap-3">
                        <input type="number" name="areaValue" step="0.01" min="0" class="input-field flex-1" placeholder="e.g. 2400"/>
                        <select name="unitId" class="input-field w-36">
                            <c:forEach var="unit" items="${areaUnits}">
                                <option value="${unit.itemId}">${unit.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <p class="text-xs text-slate-400 mt-1">Shown on the listing card alongside the price</p>
                </div>
            </div>

            <div class="bg-slate-50 dark:bg-slate-800/50 px-8 py-5 flex justify-between items-center border-t border-slate-100 dark:border-slate-800">
                <a href="${pageContext.request.contextPath}/user/sell/step2" class="px-6 py-2.5 rounded-xl border border-slate-300 dark:border-slate-600 text-slate-700 dark:text-slate-300 font-bold hover:bg-slate-100 dark:hover:bg-slate-800 flex items-center gap-2 text-sm transition-all">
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
function updateSymbol() {
    var v = document.getElementById('currencyCode').value;
    var parts = v.split('|');
    document.getElementById('currSymbol').textContent = parts[1] || '$';
    formatPrice(document.getElementById('askingPrice').value);
}

function formatPrice(val) {
    var v = parseFloat(val) || 0;
    var parts = document.getElementById('currencyCode').value.split('|');
    var code = parts[0], sym = parts[1] || '$';
    var preview = document.getElementById('pricePreview');
    if (v <= 0) { preview.textContent = 'Enter a price to see formatted value'; return; }

    var formatted = '';
    if (code === 'INR' || code === 'NPR' || code === 'LKR') {
        // Indian/South Asian numbering
        if (v >= 10000000) formatted = sym + ' ' + (v/10000000).toFixed(2) + ' Crore';
        else if (v >= 100000) formatted = sym + ' ' + (v/100000).toFixed(2) + ' Lakh';
        else formatted = sym + ' ' + v.toLocaleString('en-IN');
    } else {
        if (v >= 1000000) formatted = sym + ' ' + (v/1000000).toFixed(2) + 'M';
        else if (v >= 1000) formatted = sym + ' ' + (v/1000).toFixed(1) + 'K';
        else formatted = sym + ' ' + v.toLocaleString();
    }
    preview.textContent = formatted;
}
</script>
</body>
</html>
