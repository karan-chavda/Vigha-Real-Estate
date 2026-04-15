<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Real Estate - Admin Dashboard</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen flex flex-col pb-20">
<jsp:include page="/WEB-INF/jsp/common/admin-navbar.jsp"/>
<main class="flex-grow container mx-auto px-4 py-6 max-w-5xl">
    <div class="bg-primary w-full rounded-xl p-8 mb-6 text-white shadow-lg flex flex-col justify-center relative overflow-hidden">
        <div class="absolute top-0 right-0 -mr-8 -mt-8 w-32 h-32 bg-white opacity-10 rounded-full blur-2xl"></div>
        <div class="absolute bottom-0 left-0 -ml-8 -mb-8 w-24 h-24 bg-black opacity-10 rounded-full blur-xl"></div>
        <div class="relative z-10">
            <h1 class="text-2xl md:text-3xl font-bold flex items-center gap-2 mb-1">Welcome, Admin! 👋</h1>
            <div class="flex items-center gap-2 text-primary-50">
                <span class="bg-white/20 px-2 py-0.5 rounded text-xs font-medium backdrop-blur-sm">AD0001</span>
                <span class="text-sm opacity-90">System Overview</span>
            </div>
        </div>
    </div>
    <div class="grid grid-cols-2 md:grid-cols-4 gap-4 mb-8">
        <div class="bg-white dark:bg-slate-800 p-5 rounded-xl shadow-sm border border-slate-100 dark:border-slate-700 flex flex-col items-center justify-center text-center hover:border-primary/30 transition-colors">
            <p class="text-3xl font-bold text-slate-800 dark:text-white mb-1">${totalUsers}</p>
            <p class="text-[11px] md:text-xs text-slate-500 font-semibold uppercase tracking-wide">Users</p>
        </div>
        <div class="bg-white dark:bg-slate-800 p-5 rounded-xl shadow-sm border border-slate-100 dark:border-slate-700 flex flex-col items-center justify-center text-center hover:border-primary/30 transition-colors">
            <p class="text-3xl font-bold text-slate-800 dark:text-white mb-1">${totalBrokers}</p>
            <p class="text-[11px] md:text-xs text-slate-500 font-semibold uppercase tracking-wide">Brokers</p>
        </div>
        <div class="bg-white dark:bg-slate-800 p-5 rounded-xl shadow-sm border border-slate-100 dark:border-slate-700 flex flex-col items-center justify-center text-center hover:border-primary/30 transition-colors">
            <p class="text-3xl font-bold text-slate-800 dark:text-white mb-1">${totalListings}</p>
            <p class="text-[11px] md:text-xs text-slate-500 font-semibold uppercase tracking-wide">Listings</p>
        </div>
        <div class="bg-white dark:bg-slate-800 p-5 rounded-xl shadow-sm border border-slate-100 dark:border-slate-700 flex flex-col items-center justify-center text-center hover:border-primary/30 transition-colors">
            <p class="text-3xl font-bold text-slate-800 dark:text-white mb-1">${pendingCount}</p>
            <p class="text-[11px] md:text-xs text-slate-500 font-semibold uppercase tracking-wide">Pending</p>
        </div>
    </div>
    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
        <a href="${pageContext.request.contextPath}/admin/users" class="bg-white dark:bg-slate-800 p-6 rounded-xl shadow-sm border border-slate-100 hover:border-primary/30 transition-colors flex items-center gap-4">
            <div class="w-12 h-12 bg-primary/10 rounded-xl flex items-center justify-center text-primary"><span class="material-symbols-outlined text-2xl">group</span></div>
            <div><h3 class="font-bold text-slate-800 dark:text-white">Manage Users</h3><p class="text-xs text-slate-500">View, edit, and manage users</p></div>
        </a>
        <a href="${pageContext.request.contextPath}/admin/properties" class="bg-white dark:bg-slate-800 p-6 rounded-xl shadow-sm border border-slate-100 hover:border-primary/30 transition-colors flex items-center gap-4">
            <div class="w-12 h-12 bg-primary/10 rounded-xl flex items-center justify-center text-primary"><span class="material-symbols-outlined text-2xl">real_estate_agent</span></div>
            <div><h3 class="font-bold text-slate-800 dark:text-white">Manage Properties</h3><p class="text-xs text-slate-500">Review and manage listings</p></div>
        </a>
    </div>
</main>
<jsp:include page="/WEB-INF/jsp/common/admin-bottomnav.jsp">
    <jsp:param name="activeTab" value="dashboard"/>
</jsp:include>
</body>
</html>
