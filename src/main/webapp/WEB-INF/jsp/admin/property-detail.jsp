<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Admin - Property Details</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen flex flex-col pb-20">
<jsp:include page="/WEB-INF/jsp/common/admin-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4">
    <div class="w-full max-w-[800px] bg-white dark:bg-slate-900 rounded-2xl shadow-sm border border-slate-200 dark:border-slate-800 overflow-hidden">
        <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800 flex items-center justify-between">
            <div>
                <h1 class="text-xl font-bold text-slate-800 dark:text-white">Property Details</h1>
                <p class="text-sm text-slate-500 mt-1">ID: #PROP-${String.format("%04d", property.propertyId)}</p>
            </div>
            <c:choose>
                <c:when test="${property.status == 'ACTIVE'}"><span class="status-badge status-active">Active</span></c:when>
                <c:when test="${property.status == 'PENDING' || property.status == 'PENDING_REVIEW'}"><span class="status-badge status-pending">Pending Review</span></c:when>
                <c:otherwise><span class="status-badge status-sold">${property.status}</span></c:otherwise>
            </c:choose>
        </div>
        <div class="p-8 space-y-6">
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                <div class="p-4 bg-slate-50 dark:bg-slate-800 rounded-xl">
                    <p class="text-xs text-slate-500 font-bold uppercase mb-1">Property Name</p>
                    <p class="font-bold text-slate-800 dark:text-white">${property.propertyName}</p>
                </div>
                <div class="p-4 bg-slate-50 dark:bg-slate-800 rounded-xl">
                    <p class="text-xs text-slate-500 font-bold uppercase mb-1">Land Type</p>
                    <p class="font-bold text-slate-800 dark:text-white">${property.landTypeName}</p>
                </div>
                <div class="p-4 bg-slate-50 dark:bg-slate-800 rounded-xl">
                    <p class="text-xs text-slate-500 font-bold uppercase mb-1">Survey Number</p>
                    <p class="font-bold text-slate-800 dark:text-white">${property.surveyNumber != null ? property.surveyNumber : 'N/A'}</p>
                </div>
                <div class="p-4 bg-slate-50 dark:bg-slate-800 rounded-xl">
                    <p class="text-xs text-slate-500 font-bold uppercase mb-1">Owner</p>
                    <p class="font-bold text-slate-800 dark:text-white">${property.ownerName}</p>
                </div>
            </div>
            <c:if test="${property.description != null && !property.description.isEmpty()}">
                <div class="p-4 bg-slate-50 dark:bg-slate-800 rounded-xl">
                    <p class="text-xs text-slate-500 font-bold uppercase mb-1">Description</p>
                    <p class="text-sm text-slate-700 dark:text-slate-300">${property.description}</p>
                </div>
            </c:if>
            <div>
                <h3 class="text-sm font-bold text-slate-500 uppercase mb-3">Location</h3>
                <div class="grid grid-cols-2 md:grid-cols-4 gap-3">
                    <div class="p-3 bg-slate-50 dark:bg-slate-800 rounded-xl text-center">
                        <p class="text-[10px] text-slate-400 uppercase">State</p>
                        <p class="font-bold text-sm">${property.stateName != null ? property.stateName : 'N/A'}</p>
                    </div>
                    <div class="p-3 bg-slate-50 dark:bg-slate-800 rounded-xl text-center">
                        <p class="text-[10px] text-slate-400 uppercase">District</p>
                        <p class="font-bold text-sm">${property.districtName != null ? property.districtName : 'N/A'}</p>
                    </div>
                    <div class="p-3 bg-slate-50 dark:bg-slate-800 rounded-xl text-center">
                        <p class="text-[10px] text-slate-400 uppercase">Taluka</p>
                        <p class="font-bold text-sm">${property.talukaName != null ? property.talukaName : 'N/A'}</p>
                    </div>
                    <div class="p-3 bg-slate-50 dark:bg-slate-800 rounded-xl text-center">
                        <p class="text-[10px] text-slate-400 uppercase">Village</p>
                        <p class="font-bold text-sm">${property.locationDisplay}</p>
                    </div>
                </div>
            </div>
            <c:if test="${not empty property.areas}">
                <div>
                    <h3 class="text-sm font-bold text-slate-500 uppercase mb-3">Area &amp; Pricing</h3>
                    <div class="rounded-xl border border-slate-200 overflow-hidden">
                        <table class="w-full text-left">
                            <thead class="bg-slate-50"><tr class="text-xs font-bold uppercase text-slate-500"><th class="p-3">Unit</th><th class="p-3">Area</th><th class="p-3">Price/Unit</th><th class="p-3 text-right">Total</th></tr></thead>
                            <tbody class="divide-y divide-slate-100 text-sm">
                                <c:forEach var="a" items="${property.areas}">
                                    <tr><td class="p-3 font-bold">${a.unitName}</td><td class="p-3">${a.areaValue}</td><td class="p-3">&#8377; ${a.pricePerUnit}</td><td class="p-3 text-right font-bold">&#8377; ${a.totalPrice}</td></tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </c:if>
            <c:if test="${not empty property.featureNames}">
                <div>
                    <h3 class="text-sm font-bold text-slate-500 uppercase mb-3">Features</h3>
                    <div class="flex flex-wrap gap-2">
                        <c:forEach var="f" items="${property.featureNames}">
                            <span class="px-3 py-1.5 rounded-lg bg-teal-50 text-primary text-xs font-bold border border-primary/20">${f}</span>
                        </c:forEach>
                    </div>
                </div>
            </c:if>
            <div>
                <h3 class="text-sm font-bold text-slate-500 uppercase mb-3">Change Status</h3>
                <form action="${pageContext.request.contextPath}/admin/properties" method="post" class="flex items-center gap-3">
                    <input type="hidden" name="_csrf" value="${_csrf}"/>
                    <input type="hidden" name="action" value="updateStatus"/>
                    <input type="hidden" name="propertyId" value="${property.propertyId}"/>
                    <select name="status" class="px-4 py-2 rounded-xl border border-slate-200 dark:bg-slate-800 text-sm">
                        <option value="ACTIVE" ${property.status == 'ACTIVE' ? 'selected' : ''}>Active</option>
                        <option value="PENDING" ${property.status == 'PENDING' ? 'selected' : ''}>Pending</option>
                        <option value="SOLD" ${property.status == 'SOLD' ? 'selected' : ''}>Sold</option>
                        <option value="REJECTED" ${property.status == 'REJECTED' ? 'selected' : ''}>Rejected</option>
                    </select>
                    <button type="submit" class="px-4 py-2 rounded-xl bg-primary text-white font-bold text-sm hover:bg-primary-dark">Update</button>
                </form>
            </div>
        </div>
        <div class="px-8 py-5 border-t border-slate-100 dark:border-slate-800">
            <a href="${pageContext.request.contextPath}/admin/properties" class="px-6 py-2.5 rounded-xl border border-slate-300 text-slate-700 font-bold hover:bg-slate-50 flex items-center gap-2 text-sm inline-flex">
                <span class="material-symbols-outlined text-[18px]">arrow_back</span> Back to Properties
            </a>
        </div>
    </div>
</main>
<jsp:include page="/WEB-INF/jsp/common/admin-bottomnav.jsp">
    <jsp:param name="activeTab" value="properties"/>
</jsp:include>
</body>
</html>
