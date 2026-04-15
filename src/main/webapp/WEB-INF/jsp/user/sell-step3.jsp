<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Real Estate - Sell Property Step 3</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4 pb-24">
    <div class="w-full max-w-[800px] bg-white dark:bg-slate-900 rounded-2xl shadow-sm border border-slate-200 dark:border-slate-800 overflow-hidden">
        <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800 flex items-center justify-between">
            <div><h1 class="text-xl font-bold text-slate-800 dark:text-white">Step 3 of 4: Area &amp; Pricing</h1></div>
            <div class="circular-progress shadow-sm shrink-0" style="background: conic-gradient(#0f766e 270deg, #e2e8f0 0deg)">
                <span class="dark:text-white">3/4</span>
            </div>
        </div>
        <form action="${pageContext.request.contextPath}/user/sell/step3" method="post">
        <div class="p-8">
            <div class="rounded-xl border border-slate-200 overflow-hidden mb-8 shadow-sm">
                <table class="w-full text-left">
                    <thead class="bg-slate-50 dark:bg-slate-800">
                        <tr class="text-xs font-bold uppercase text-slate-500">
                            <th class="p-4">Unit</th><th class="p-4">Area</th><th class="p-4">Price</th><th class="p-4 text-right">Total</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-slate-100 dark:bg-slate-900">
                        <c:forEach var="unit" items="${areaUnits}">
                        <tr>
                            <td class="p-4 text-sm font-bold">${unit.name}
                                <input type="hidden" name="unitId" value="${unit.itemId}"/>
                            </td>
                            <td class="p-4"><input name="areaValue" class="w-full rounded-lg border-slate-300 dark:bg-slate-800 text-xs" placeholder="0.0" type="number" step="0.01" oninput="calcRow(this)"/></td>
                            <td class="p-4"><input name="pricePerUnit" class="w-full rounded-lg border-slate-300 dark:bg-slate-800 text-xs" placeholder="₹ 0" type="number" step="0.01" oninput="calcRow(this)"/></td>
                            <td class="p-4 text-right font-bold text-sm row-total">₹ 0</td>
                        </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
            <div class="bg-primary rounded-2xl p-6 flex justify-between items-center text-white shadow-lg">
                <div class="flex items-center gap-3"><span class="material-symbols-outlined">payments</span><div><p class="text-xs font-bold">Estimated Total</p></div></div>
                <div class="text-3xl font-bold" id="grandTotal">₹ 0</div>
            </div>
        </div>
        <div class="bg-white dark:bg-slate-900 px-8 py-5 flex justify-between items-center border-t border-slate-100 dark:border-slate-800">
            <a href="${pageContext.request.contextPath}/user/sell/step2" class="px-6 py-2.5 rounded-xl border border-slate-300 text-slate-700 font-bold hover:bg-slate-50 flex items-center gap-2 text-sm">
                <span class="material-symbols-outlined text-[18px]">arrow_back</span> Back
            </a>
            <button type="submit" class="px-8 py-2.5 rounded-xl bg-primary hover:bg-primary-dark text-white font-bold shadow-md flex items-center gap-2 text-sm">
                Next Step <span class="material-symbols-outlined text-[18px]">arrow_forward</span>
            </button>
        </div>
        </form>
    </div>
</main>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp">
    <jsp:param name="activeTab" value="sell"/>
</jsp:include>
<script>
function calcRow(el) {
    var row = el.closest('tr');
    var area = parseFloat(row.querySelector('[name=areaValue]').value) || 0;
    var price = parseFloat(row.querySelector('[name=pricePerUnit]').value) || 0;
    row.querySelector('.row-total').textContent = '₹ ' + (area * price).toLocaleString('en-IN');
    var total = 0;
    document.querySelectorAll('tbody tr').forEach(function(r) {
        var a = parseFloat(r.querySelector('[name=areaValue]').value) || 0;
        var p = parseFloat(r.querySelector('[name=pricePerUnit]').value) || 0;
        total += a * p;
    });
    document.getElementById('grandTotal').textContent = '₹ ' + total.toLocaleString('en-IN');
}
</script>
</body>
</html>
