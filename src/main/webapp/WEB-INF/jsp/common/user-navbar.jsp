<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<nav class="bg-white/80 dark:bg-surface-dark/80 backdrop-blur-xl border-b border-slate-200/50 dark:border-slate-700/50 px-6 h-16 flex items-center justify-between sticky top-0 z-40">
    <div class="flex items-center gap-3">
        <a href="${pageContext.request.contextPath}/user/dashboard" class="flex items-center gap-2">
            <div class="w-8 h-8 bg-gradient-to-br from-primary to-primary-light rounded-lg flex items-center justify-center">
                <span class="material-symbols-outlined text-white text-lg">corporate_fare</span>
            </div>
            <span class="text-lg font-extrabold text-primary tracking-tight">Vigha</span>
        </a>
    </div>
    <div class="hidden md:flex items-center bg-slate-100 dark:bg-slate-800 rounded-xl px-4 py-2 w-72">
        <span class="material-symbols-outlined text-slate-400 text-[20px] mr-2">search</span>
        <form action="${pageContext.request.contextPath}/user/search" method="get" class="w-full">
            <input name="q" class="bg-transparent text-sm w-full outline-none text-slate-700 dark:text-slate-200 placeholder-slate-400" placeholder="Search properties..." />
        </form>
    </div>
    <div class="flex items-center gap-3">
        <button class="text-slate-500 hover:text-primary dark:text-slate-400 transition-colors p-1.5 rounded-lg hover:bg-slate-100 dark:hover:bg-slate-800" onclick="document.documentElement.classList.toggle('dark')">
            <span class="material-symbols-outlined text-[22px]">dark_mode</span>
        </button>
        <a href="${pageContext.request.contextPath}/user/notifications" class="relative text-slate-500 hover:text-primary dark:text-slate-400 transition-colors p-1.5 rounded-lg hover:bg-slate-100 dark:hover:bg-slate-800">
            <span class="material-symbols-outlined text-[22px]">notifications</span>
            <span id="notifBadge" class="absolute -top-0.5 -right-0.5 min-w-[18px] h-[18px] bg-red-500 rounded-full text-[10px] font-bold text-white flex items-center justify-center px-1 border-2 border-white dark:border-surface-dark" style="display:none"></span>
        </a>
        <a href="${pageContext.request.contextPath}/user/profile" class="w-9 h-9 bg-gradient-to-br from-primary to-primary-light text-white rounded-full flex items-center justify-center font-bold text-sm shadow-md ring-2 ring-primary/20 hover:ring-primary/40 transition-all" title="Profile">
            <c:choose>
                <c:when test="${not empty user.profileImage}">
                    <img src="${pageContext.request.contextPath}/uploads/${user.profileImage}" class="w-9 h-9 rounded-full object-cover" alt=""/>
                </c:when>
                <c:otherwise>${user.initials}</c:otherwise>
            </c:choose>
        </a>
        <a href="${pageContext.request.contextPath}/logout" class="text-slate-400 hover:text-red-500 transition-colors p-1.5 rounded-lg hover:bg-red-50 dark:hover:bg-red-900/20" title="Logout">
            <span class="material-symbols-outlined text-[22px]">logout</span>
        </a>
    </div>
</nav>
<script>
(function(){
    fetch('${pageContext.request.contextPath}/user/notifications?format=json')
    .then(function(r){return r.json()})
    .then(function(d){
        var badge = document.getElementById('notifBadge');
        if(d.unreadCount > 0){ badge.textContent = d.unreadCount; badge.style.display='flex'; }
    }).catch(function(){});
})();
</script>
