<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Admin - Manage Users</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen flex flex-col pb-20">
<jsp:include page="/WEB-INF/jsp/common/admin-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4">
    <div class="w-full max-w-[1000px] bg-white dark:bg-slate-900 rounded-2xl shadow-sm border border-slate-200 dark:border-slate-800 overflow-hidden">
        <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800 flex items-center justify-between">
            <div>
                <h1 class="text-xl font-bold text-slate-800 dark:text-white">Manage Users</h1>
                <p class="text-sm text-slate-500 dark:text-slate-400 mt-1">View, edit, and manage user roles and permissions.</p>
            </div>
            <a href="${pageContext.request.contextPath}/admin/users?action=add" class="bg-primary hover:bg-primary-dark text-white text-sm font-medium px-4 py-2 rounded-lg shadow-sm transition-colors flex items-center gap-2">
                <span class="material-symbols-outlined text-[18px]">add</span> Add User
            </a>
        </div>
        <div class="p-0 overflow-x-auto">
            <table class="w-full text-left border-collapse">
                <thead>
                    <tr class="bg-slate-50 dark:bg-slate-800/50 border-b border-slate-100 dark:border-slate-700 text-xs uppercase text-slate-500 dark:text-slate-400 font-semibold">
                        <th class="px-6 py-4">User Details</th>
                        <th class="px-6 py-4">Role</th>
                        <th class="px-6 py-4">Join Date</th>
                        <th class="px-6 py-4">Status</th>
                        <th class="px-6 py-4 text-right">Actions</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-slate-100 dark:divide-slate-800 text-sm">
                    <c:forEach var="u" items="${users}">
                    <tr class="hover:bg-slate-50 dark:hover:bg-slate-800/50 transition-colors">
                        <td class="px-6 py-4">
                            <div class="flex items-center gap-3">
                                <div class="w-10 h-10 rounded-full bg-slate-200 dark:bg-slate-700 flex items-center justify-center text-slate-500 dark:text-slate-400 font-bold">
                                    ${u.initials}
                                </div>
                                <div>
                                    <div class="font-medium text-slate-900 dark:text-slate-100">${u.fullName}</div>
                                    <div class="text-xs text-slate-500 dark:text-slate-400">${u.email}</div>
                                </div>
                            </div>
                        </td>
                        <td class="px-6 py-4">
                            <span class="text-slate-600 dark:text-slate-300">${u.roleName}</span>
                        </td>
                        <td class="px-6 py-4 text-slate-500 dark:text-slate-400">
                            <c:if test="${u.createdAt != null}">
                                ${u.createdAt.toString().substring(0, 10)}
                            </c:if>
                        </td>
                        <td class="px-6 py-4">
                            <c:choose>
                                <c:when test="${u.status == 'ACTIVE'}"><span class="status-badge status-active">Active</span></c:when>
                                <c:when test="${u.status == 'INACTIVE'}"><span class="status-badge status-inactive">Inactive</span></c:when>
                                <c:when test="${u.status == 'BANNED'}"><span class="status-badge status-banned">Banned</span></c:when>
                                <c:otherwise><span class="status-badge status-inactive">${u.status}</span></c:otherwise>
                            </c:choose>
                        </td>
                        <td class="px-6 py-4 text-right">
                            <a href="${pageContext.request.contextPath}/admin/users?action=edit&id=${u.userId}" class="text-slate-400 hover:text-primary transition-colors p-1 inline-block">
                                <span class="material-symbols-outlined text-[20px]">edit</span>
                            </a>
                            <a href="${pageContext.request.contextPath}/admin/users?action=delete&id=${u.userId}" onclick="return confirm('Delete this user?')" class="text-slate-400 hover:text-red-500 transition-colors p-1 ml-1 inline-block">
                                <span class="material-symbols-outlined text-[20px]">delete</span>
                            </a>
                        </td>
                    </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
        <div class="px-8 py-5 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between">
            <div class="text-sm text-slate-500 dark:text-slate-400">
                Showing <span class="font-medium text-slate-900 dark:text-slate-100">1-${users.size()}</span> of <span class="font-medium text-slate-900 dark:text-slate-100">${users.size()}</span> users
            </div>
        </div>
    </div>
</main>
<jsp:include page="/WEB-INF/jsp/common/admin-bottomnav.jsp">
    <jsp:param name="activeTab" value="users"/>
</jsp:include>
</body>
</html>
