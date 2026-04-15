<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha - Welcome &amp; Role Selection</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<div class="bg-background-light dark:bg-background-dark min-h-screen flex items-center justify-center p-4">
    <div class="max-w-5xl w-full mx-auto grid grid-cols-1 lg:grid-cols-2 gap-8 items-center">
        <div class="flex flex-col space-y-6 lg:pr-8">
            <div class="w-16 h-16 bg-primary rounded-2xl flex items-center justify-center shadow-lg shadow-primary/20">
                <span class="material-symbols-outlined text-white text-4xl">corporate_fare</span>
            </div>
            <div>
                <h1 class="text-4xl lg:text-5xl font-bold text-slate-900 dark:text-white tracking-tight mb-4">
                    Welcome to <span class="text-primary">Vigha</span>
                </h1>
                <p class="text-slate-600 dark:text-slate-400 text-lg leading-relaxed">
                    Your journey to finding the perfect property starts here. Select your role to access features tailored specifically for your needs.
                </p>
            </div>
        </div>
        <form action="${pageContext.request.contextPath}/role-selection" method="post">
        <div class="w-full bg-white dark:bg-slate-800 rounded-[32px] p-6 sm:p-8 shadow-2xl border border-slate-100 dark:border-slate-700">
            <h2 class="text-xl font-semibold text-slate-900 dark:text-white mb-6 flex items-center gap-2">
                <span class="material-symbols-outlined text-primary">badge</span>
                Who are you?
            </h2>
            <div class="grid grid-cols-1 gap-4 mb-8">
                <div class="relative cursor-pointer group rounded-xl p-4 border-2 transition-all duration-200 hover:shadow-lg border-primary bg-teal-50 dark:bg-teal-900/10 ring-2 ring-primary/20" onclick="selectRole(this,'role-user')">
                    <div class="flex items-center gap-4">
                        <div class="w-12 h-12 rounded-full flex items-center justify-center shadow-sm transition-transform group-hover:scale-110 bg-white dark:bg-slate-800 text-primary">
                            <span class="material-symbols-outlined text-2xl">person</span>
                        </div>
                        <div class="flex-1">
                            <h3 class="font-bold text-slate-900 dark:text-white text-lg">User (Buyer)</h3>
                            <p class="text-xs text-slate-500 dark:text-slate-400">I want to buy or rent a property</p>
                        </div>
                        <div class="w-6 h-6 bg-primary rounded-full flex items-center justify-center text-white transition-all duration-300 scale-100 opacity-100 role-check">
                            <span class="material-symbols-outlined text-sm font-bold">check</span>
                        </div>
                    </div>
                </div>
                <div class="relative cursor-pointer group rounded-xl p-4 border-2 transition-all duration-200 hover:shadow-lg border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800" onclick="selectRole(this,'role-broker')">
                    <div class="flex items-center gap-4">
                        <div class="w-12 h-12 rounded-full flex items-center justify-center shadow-sm transition-transform group-hover:scale-110 bg-slate-100 dark:bg-slate-700 text-slate-600">
                            <span class="material-symbols-outlined text-2xl">real_estate_agent</span>
                        </div>
                        <div class="flex-1">
                            <h3 class="font-bold text-slate-900 dark:text-white text-lg">Broker (Seller)</h3>
                            <p class="text-xs text-slate-500 dark:text-slate-400">I want to list and sell properties</p>
                        </div>
                        <div class="w-6 h-6 bg-primary rounded-full flex items-center justify-center text-white transition-all duration-300 scale-0 opacity-0 role-check">
                            <span class="material-symbols-outlined text-sm font-bold">check</span>
                        </div>
                    </div>
                </div>
                <div class="relative cursor-pointer group rounded-xl p-4 border-2 transition-all duration-200 hover:shadow-lg border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800" onclick="selectRole(this,'role-admin')">
                    <div class="flex items-center gap-4">
                        <div class="w-12 h-12 rounded-full flex items-center justify-center shadow-sm transition-transform group-hover:scale-110 bg-slate-100 dark:bg-slate-700 text-slate-600">
                            <span class="material-symbols-outlined text-2xl">admin_panel_settings</span>
                        </div>
                        <div class="flex-1">
                            <h3 class="font-bold text-slate-900 dark:text-white text-lg">Admin</h3>
                            <p class="text-xs text-slate-500 dark:text-slate-400">Manage platform &amp; users</p>
                        </div>
                        <div class="w-6 h-6 bg-primary rounded-full flex items-center justify-center text-white transition-all duration-300 scale-0 opacity-0 role-check">
                            <span class="material-symbols-outlined text-sm font-bold">check</span>
                        </div>
                    </div>
                </div>
            </div>
            <input type="hidden" name="role" id="roleInput" value="role-user"/>
            <div class="flex flex-col gap-3">
                <button type="submit" class="w-full py-3.5 bg-primary hover:bg-primary-dark text-white font-bold rounded-xl shadow-lg shadow-primary/30 active:scale-[0.98] transition-all flex items-center justify-center gap-2 group">
                    Continue to Login
                    <span class="material-symbols-outlined group-hover:translate-x-1 transition-transform text-sm">arrow_forward</span>
                </button>
                <button type="submit" class="w-full py-3.5 bg-transparent border border-slate-200 dark:border-slate-600 text-slate-600 dark:text-slate-300 hover:bg-slate-50 dark:hover:bg-slate-700 font-semibold rounded-xl active:scale-[0.98] transition-all flex items-center justify-center">
                    Create Account
                </button>
            </div>
        </div>
        </form>
    </div>
</div>
<script>
function selectRole(el, role) {
    document.getElementById('roleInput').value = role;
    document.querySelectorAll('.grid.grid-cols-1 > div').forEach(function(d) {
        d.classList.remove('border-primary','bg-teal-50','dark:bg-teal-900/10','ring-2','ring-primary/20');
        d.classList.add('border-slate-200','dark:border-slate-700','bg-white','dark:bg-slate-800');
        var icon = d.querySelector('.w-12');
        icon.classList.remove('bg-white','dark:bg-slate-800','text-primary');
        icon.classList.add('bg-slate-100','dark:bg-slate-700','text-slate-600');
        d.querySelector('.role-check').classList.remove('scale-100','opacity-100');
        d.querySelector('.role-check').classList.add('scale-0','opacity-0');
    });
    el.classList.remove('border-slate-200','dark:border-slate-700','bg-white','dark:bg-slate-800');
    el.classList.add('border-primary','bg-teal-50','dark:bg-teal-900/10','ring-2','ring-primary/20');
    var ic = el.querySelector('.w-12');
    ic.classList.remove('bg-slate-100','dark:bg-slate-700','text-slate-600');
    ic.classList.add('bg-white','dark:bg-slate-800','text-primary');
    el.querySelector('.role-check').classList.remove('scale-0','opacity-0');
    el.querySelector('.role-check').classList.add('scale-100','opacity-100');
}
</script>
</body>
</html>
