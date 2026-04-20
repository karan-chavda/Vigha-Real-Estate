<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Admin - Manage Properties</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen flex flex-col pb-20">
<jsp:include page="/WEB-INF/jsp/common/admin-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4">
    <div class="w-full max-w-[1000px] bg-white dark:bg-slate-900 rounded-2xl shadow-sm border border-slate-200 dark:border-slate-800 overflow-hidden">
        <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800 flex items-center justify-between">
            <div>
                <h1 class="text-xl font-bold text-slate-800 dark:text-white">Manage Properties</h1>
                <p class="text-sm text-slate-500 dark:text-slate-400 mt-1">Review, approve, or remove property listings.</p>
            </div>
            <a href="${pageContext.request.contextPath}/admin/properties/form" class="px-5 py-2.5 bg-primary hover:bg-primary-dark text-white rounded-xl font-bold font-sm flex items-center gap-2 shadow-sm transition-transform active:scale-95">
                <span class="material-symbols-outlined text-[18px]">add</span> Add Property
            </a>
        </div>
        <div class="overflow-x-auto">
            <table class="w-full text-left border-collapse">
                <thead>
                    <tr class="bg-slate-50 dark:bg-slate-800/50 border-b border-slate-200 dark:border-slate-700 text-xs uppercase text-slate-500 dark:text-slate-400">
                        <th class="px-8 py-4 font-semibold">Property Title</th>
                        <th class="px-6 py-4 font-semibold">Owner</th>
                        <th class="px-6 py-4 font-semibold">Status</th>
                        <th class="px-6 py-4 font-semibold text-center">Actions</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-slate-100 dark:divide-slate-800">
                    <c:forEach var="p" items="${properties}">
                    <tr class="hover:bg-slate-50 dark:hover:bg-slate-800/50 transition-colors">
                        <td class="px-8 py-4">
                            <div class="flex flex-col">
                                <span class="font-semibold text-slate-800 dark:text-white text-sm">${p.propertyName}</span>
                                <span class="text-xs text-slate-500">ID: #PROP-${String.format("%04d", p.propertyId)}</span>
                            </div>
                        </td>
                        <td class="px-6 py-4">
                            <div class="flex items-center gap-3">
                                <div class="w-8 h-8 rounded-full bg-indigo-100 text-indigo-600 flex items-center justify-center text-xs font-bold">${p.ownerInitials}</div>
                                <span class="text-sm text-slate-600 dark:text-slate-300">${p.ownerName}</span>
                            </div>
                        </td>
                        <td class="px-6 py-4">
                            <c:choose>
                                <c:when test="${p.status == 'ACTIVE'}">
                                    <span class="status-badge status-active"><span class="w-1.5 h-1.5 rounded-full bg-green-600"></span> Active</span>
                                </c:when>
                                <c:when test="${p.status == 'PENDING' || p.status == 'PENDING_REVIEW'}">
                                    <span class="status-badge status-pending"><span class="w-1.5 h-1.5 rounded-full bg-yellow-600 animate-pulse"></span> Pending Review</span>
                                </c:when>
                                <c:when test="${p.status == 'SOLD'}">
                                    <span class="status-badge status-sold"><span class="w-1.5 h-1.5 rounded-full bg-slate-400"></span> Sold</span>
                                </c:when>
                                <c:when test="${p.status == 'REJECTED'}">
                                    <span class="status-badge" style="background:#fef2f2;color:#dc2626;"><span class="w-1.5 h-1.5 rounded-full bg-red-500"></span> Rejected</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="status-badge status-inactive">${p.status}</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="px-6 py-4">
                            <div class="flex items-center justify-center gap-1.5">
                                <c:if test="${p.status == 'PENDING_REVIEW' || p.status == 'PENDING'}">
                                    <form method="post" action="${pageContext.request.contextPath}/admin/properties" style="display:inline">
                                        <input type="hidden" name="_csrf" value="${_csrf}"/>
                                        <input type="hidden" name="action" value="updateStatus"/>
                                        <input type="hidden" name="propertyId" value="${p.propertyId}"/>
                                        <input type="hidden" name="status" value="ACTIVE"/>
                                        <button type="submit" class="p-1.5 text-green-500 hover:bg-green-50 dark:hover:bg-green-900/20 rounded-full transition-all" title="Approve">
                                            <span class="material-symbols-outlined text-[20px]">check_circle</span>
                                        </button>
                                    </form>
                                    <form method="post" action="${pageContext.request.contextPath}/admin/properties" style="display:inline">
                                        <input type="hidden" name="_csrf" value="${_csrf}"/>
                                        <input type="hidden" name="action" value="updateStatus"/>
                                        <input type="hidden" name="propertyId" value="${p.propertyId}"/>
                                        <input type="hidden" name="status" value="REJECTED"/>
                                        <button type="submit" class="p-1.5 text-red-400 hover:bg-red-50 dark:hover:bg-red-900/20 rounded-full transition-all" title="Reject">
                                            <span class="material-symbols-outlined text-[20px]">cancel</span>
                                        </button>
                                    </form>
                                </c:if>
                                <a href="${pageContext.request.contextPath}/admin/properties?action=view&id=${p.propertyId}" class="p-1.5 text-slate-400 hover:text-primary hover:bg-slate-100 dark:hover:bg-slate-800 rounded-full transition-all" title="View Details">
                                    <span class="material-symbols-outlined text-[20px]">visibility</span>
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/properties/form?id=${p.propertyId}" class="p-1.5 text-slate-400 hover:text-indigo-500 hover:bg-indigo-50 dark:hover:bg-indigo-900/20 rounded-full transition-all" title="Edit Property">
                                    <span class="material-symbols-outlined text-[20px]">edit</span>
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/properties?action=delete&id=${p.propertyId}" onclick="return confirm('Delete this property?')" class="p-1.5 text-slate-400 hover:text-red-500 hover:bg-red-50 dark:hover:bg-red-900/20 rounded-full transition-all" title="Delete Property">
                                    <span class="material-symbols-outlined text-[20px]">delete</span>
                                </a>
                            </div>
                        </td>
                    </tr>
                    </c:forEach>
                    <c:if test="${empty properties}">
                        <tr>
                            <td colspan="4" class="px-8 py-16 text-center">
                                <div class="flex flex-col items-center">
                                    <span class="material-symbols-outlined text-5xl text-slate-300 mb-4">inventory_2</span>
                                    <p class="text-slate-500 font-medium">No properties found</p>
                                </div>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
        <div class="px-8 py-5 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between">
            <span class="text-sm text-slate-500 dark:text-slate-400">Showing 1-${properties.size()} of ${properties.size()} properties</span>
        </div>
    </div>
</main>
<jsp:include page="/WEB-INF/jsp/common/admin-bottomnav.jsp">
    <jsp:param name="activeTab" value="properties"/>
</jsp:include>
</body>
</html>
