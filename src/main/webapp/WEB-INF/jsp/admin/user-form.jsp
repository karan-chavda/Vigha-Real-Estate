<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Admin - ${editUser != null ? 'Edit' : 'Add'} User</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen flex flex-col pb-20">
<jsp:include page="/WEB-INF/jsp/common/admin-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4">
    <div class="w-full max-w-[700px] bg-white dark:bg-slate-900 rounded-2xl shadow-sm border border-slate-200 dark:border-slate-800 overflow-hidden">
        <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800">
            <h1 class="text-xl font-bold text-slate-800 dark:text-white">${editUser != null ? 'Edit User' : 'Add New User'}</h1>
            <p class="text-sm text-slate-500 dark:text-slate-400 mt-1">${editUser != null ? 'Update user details below.' : 'Fill in the details to create a new user.'}</p>
        </div>
        <form action="${pageContext.request.contextPath}/admin/users" method="post">
            <input type="hidden" name="_csrf" value="${_csrf}"/>
            <input type="hidden" name="action" value="${editUser != null ? 'update' : 'create'}"/>
            <c:if test="${editUser != null}">
                <input type="hidden" name="userId" value="${editUser.userId}"/>
            </c:if>
            <div class="p-8 space-y-6">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div class="space-y-2">
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">First Name*</label>
                        <input name="firstName" value="${editUser != null ? editUser.firstName : ''}" class="w-full px-4 py-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800" placeholder="First Name" required/>
                    </div>
                    <div class="space-y-2">
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Last Name*</label>
                        <input name="lastName" value="${editUser != null ? editUser.lastName : ''}" class="w-full px-4 py-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800" placeholder="Last Name" required/>
                    </div>
                </div>
                <div class="space-y-2">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Email*</label>
                    <input name="email" type="email" value="${editUser != null ? editUser.email : ''}" class="w-full px-4 py-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800" placeholder="user@example.com" required/>
                </div>
                <div class="space-y-2">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Mobile</label>
                    <input name="mobile" value="${editUser != null ? editUser.mobile : ''}" class="w-full px-4 py-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800" placeholder="Mobile Number"/>
                </div>
                <c:if test="${editUser == null}">
                    <div class="space-y-2">
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Password*</label>
                        <input name="password" type="password" class="w-full px-4 py-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800" placeholder="Password" required/>
                    </div>
                </c:if>
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div class="space-y-2">
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Role*</label>
                        <select name="roleId" class="w-full px-4 py-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800" required>
                            <c:forEach var="r" items="${roles}">
                                <option value="${r.itemId}" ${editUser != null && editUser.roleId == r.itemId ? 'selected' : ''}>${r.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <c:if test="${editUser != null}">
                        <div class="space-y-2">
                            <label class="block text-sm font-bold text-slate-700 dark:text-slate-300">Status*</label>
                            <select name="status" class="w-full px-4 py-3 rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800" required>
                                <option value="ACTIVE" ${editUser.status == 'ACTIVE' ? 'selected' : ''}>Active</option>
                                <option value="INACTIVE" ${editUser.status == 'INACTIVE' ? 'selected' : ''}>Inactive</option>
                                <option value="BANNED" ${editUser.status == 'BANNED' ? 'selected' : ''}>Banned</option>
                            </select>
                        </div>
                    </c:if>
                </div>
            </div>
            <div class="px-8 py-5 border-t border-slate-100 dark:border-slate-800 flex justify-between items-center">
                <a href="${pageContext.request.contextPath}/admin/users" class="px-6 py-2.5 rounded-xl border border-slate-300 text-slate-700 font-bold hover:bg-slate-50 flex items-center gap-2 text-sm">
                    <span class="material-symbols-outlined text-[18px]">arrow_back</span> Cancel
                </a>
                <button type="submit" class="px-8 py-2.5 rounded-xl bg-primary hover:bg-primary-dark text-white font-bold shadow-md flex items-center gap-2 text-sm">
                    <span class="material-symbols-outlined text-[18px]">check</span> ${editUser != null ? 'Update User' : 'Create User'}
                </button>
            </div>
        </form>
    </div>
</main>
<jsp:include page="/WEB-INF/jsp/common/admin-bottomnav.jsp">
    <jsp:param name="activeTab" value="users"/>
</jsp:include>
</body>
</html>
