<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Real Estate - Settings</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
    <main class="container mx-auto px-4 py-6 max-w-5xl">
        <div class="bg-primary w-full rounded-2xl p-8 mb-6 text-white shadow-lg flex items-center gap-3 relative overflow-hidden">
            <span class="material-symbols-outlined text-3xl">settings</span>
            <h1 class="text-2xl font-bold">Settings</h1>
        </div>
        <div class="space-y-4">
            <div class="bg-white dark:bg-slate-800 p-5 rounded-2xl border border-slate-200 dark:border-slate-700 flex items-center justify-between opacity-70 cursor-default">
                <div class="flex items-center gap-4">
                    <div class="w-10 h-10 rounded-xl bg-primary/10 text-primary flex items-center justify-center"><span class="material-symbols-outlined">notifications</span></div>
                    <div><h3 class="font-bold text-slate-800 dark:text-white">Notifications</h3><p class="text-xs text-slate-500">Manage your alerts and updates</p></div>
                </div>
                <span class="material-symbols-outlined text-slate-400">chevron_right</span>
            </div>
            <div class="bg-white dark:bg-slate-800 p-5 rounded-2xl border border-slate-200 dark:border-slate-700 flex items-center justify-between opacity-70 cursor-default">
                <div class="flex items-center gap-4">
                    <div class="w-10 h-10 rounded-xl bg-primary/10 text-primary flex items-center justify-center"><span class="material-symbols-outlined">security</span></div>
                    <div><h3 class="font-bold text-slate-800 dark:text-white">Privacy & Security</h3><p class="text-xs text-slate-500">Control your account safety</p></div>
                </div>
                <span class="material-symbols-outlined text-slate-400">chevron_right</span>
            </div>
            <a href="${pageContext.request.contextPath}/" class="bg-white dark:bg-slate-800 p-5 rounded-2xl border border-slate-200 dark:border-slate-700 flex items-center justify-between cursor-pointer hover:bg-slate-50 dark:hover:bg-slate-700/50 transition-colors block">
                <div class="flex items-center gap-4">
                    <div class="w-10 h-10 rounded-xl bg-primary/10 text-primary flex items-center justify-center"><span class="material-symbols-outlined">language</span></div>
                    <div><h3 class="font-bold text-slate-800 dark:text-white">App Language</h3><p class="text-xs text-slate-500">Change your preferred language</p></div>
                </div>
                <span class="material-symbols-outlined text-slate-400">chevron_right</span>
            </a>
            <div class="bg-white dark:bg-slate-800 p-5 rounded-2xl border border-slate-200 dark:border-slate-700 flex items-center justify-between opacity-70 cursor-default">
                <div class="flex items-center gap-4">
                    <div class="w-10 h-10 rounded-xl bg-primary/10 text-primary flex items-center justify-center"><span class="material-symbols-outlined">help</span></div>
                    <div><h3 class="font-bold text-slate-800 dark:text-white">Help & Support</h3><p class="text-xs text-slate-500">Get assistance or report issues</p></div>
                </div>
                <span class="material-symbols-outlined text-slate-400">chevron_right</span>
            </div>
        </div>
    </main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp">
    <jsp:param name="activeTab" value="settings"/>
</jsp:include>
</body>
</html>
