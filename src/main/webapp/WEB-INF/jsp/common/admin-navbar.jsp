<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<nav class="bg-white dark:bg-slate-900 border-b border-slate-200 dark:border-slate-800 px-6 h-16 flex items-center justify-between sticky top-0 z-40 shadow-sm">
    <div class="flex items-center gap-2">
        <div class="text-xl font-bold text-primary dark:text-primary flex items-center gap-2">
            <span class="material-symbols-outlined text-primary">apartment</span>
            Vigha Admin
        </div>
    </div>
    <div class="flex items-center gap-4">
        <button class="text-slate-500 hover:text-primary dark:text-slate-400 dark:hover:text-white transition-colors" onclick="document.documentElement.classList.toggle('dark')">
            <span class="material-symbols-outlined text-[24px]">dark_mode</span>
        </button>
        <div class="relative">
            <button class="text-slate-500 hover:text-primary dark:text-slate-400 dark:hover:text-white transition-colors">
                <span class="material-symbols-outlined text-[24px]">notifications</span>
            </button>
            <span class="absolute top-0 right-0 w-2 h-2 bg-red-500 rounded-full border-2 border-white dark:border-slate-900"></span>
        </div>
        <div class="w-9 h-9 bg-primary text-white rounded-full flex items-center justify-center font-bold text-sm shadow-sm ring-2 ring-primary/20">
            A
        </div>
        <a href="${pageContext.request.contextPath}/logout" class="text-slate-500 hover:text-red-500 dark:text-slate-400 dark:hover:text-red-400 transition-colors flex items-center" title="Logout">
            <span class="material-symbols-outlined text-[24px]">logout</span>
        </a>
    </div>
</nav>
