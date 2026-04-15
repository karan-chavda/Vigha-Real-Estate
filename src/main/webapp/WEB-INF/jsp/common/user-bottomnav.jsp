<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- param: activeTab = dashboard|browse|chat|matches|profile --%>
<div class="fixed bottom-0 left-0 right-0 bg-white/90 dark:bg-surface-dark/90 backdrop-blur-xl border-t border-slate-200/50 dark:border-slate-700/50 z-50">
    <div class="flex items-center justify-around px-2 py-1.5 max-w-5xl mx-auto">
        <a href="${pageContext.request.contextPath}/user/dashboard" class="flex flex-col items-center justify-center gap-0.5 w-full py-1 transition-all relative ${param.activeTab == 'dashboard' ? 'text-primary' : 'text-slate-400 hover:text-slate-600 dark:hover:text-slate-300'}">
            <c:if test="${param.activeTab == 'dashboard'}"><span class="absolute -top-1.5 w-8 h-1 bg-gradient-to-r from-primary to-primary-light rounded-b-full"></span></c:if>
            <span class="material-symbols-outlined text-[22px] ${param.activeTab == 'dashboard' ? 'filled' : ''}">dashboard</span>
            <span class="text-[10px] font-semibold">Home</span>
        </a>
        <a href="${pageContext.request.contextPath}/user/browse" class="flex flex-col items-center justify-center gap-0.5 w-full py-1 transition-all relative ${param.activeTab == 'browse' ? 'text-primary' : 'text-slate-400 hover:text-slate-600 dark:hover:text-slate-300'}">
            <c:if test="${param.activeTab == 'browse'}"><span class="absolute -top-1.5 w-8 h-1 bg-gradient-to-r from-primary to-primary-light rounded-b-full"></span></c:if>
            <span class="material-symbols-outlined text-[22px] ${param.activeTab == 'browse' ? 'filled' : ''}">explore</span>
            <span class="text-[10px] font-semibold">Browse</span>
        </a>
        <a href="${pageContext.request.contextPath}/user/chat" class="flex flex-col items-center justify-center gap-0.5 w-full py-1 transition-all relative ${param.activeTab == 'chat' ? 'text-primary' : 'text-slate-400 hover:text-slate-600 dark:hover:text-slate-300'}">
            <c:if test="${param.activeTab == 'chat'}"><span class="absolute -top-1.5 w-8 h-1 bg-gradient-to-r from-primary to-primary-light rounded-b-full"></span></c:if>
            <span class="material-symbols-outlined text-[22px] ${param.activeTab == 'chat' ? 'filled' : ''}">chat</span>
            <span class="text-[10px] font-semibold">Chat</span>
        </a>
        <a href="${pageContext.request.contextPath}/user/matches" class="flex flex-col items-center justify-center gap-0.5 w-full py-1 transition-all relative ${param.activeTab == 'matches' ? 'text-primary' : 'text-slate-400 hover:text-slate-600 dark:hover:text-slate-300'}">
            <c:if test="${param.activeTab == 'matches'}"><span class="absolute -top-1.5 w-8 h-1 bg-gradient-to-r from-primary to-primary-light rounded-b-full"></span></c:if>
            <span class="material-symbols-outlined text-[22px] ${param.activeTab == 'matches' ? 'filled' : ''}">handshake</span>
            <span class="text-[10px] font-semibold">Matches</span>
        </a>
        <a href="${pageContext.request.contextPath}/user/profile" class="flex flex-col items-center justify-center gap-0.5 w-full py-1 transition-all relative ${param.activeTab == 'profile' ? 'text-primary' : 'text-slate-400 hover:text-slate-600 dark:hover:text-slate-300'}">
            <c:if test="${param.activeTab == 'profile'}"><span class="absolute -top-1.5 w-8 h-1 bg-gradient-to-r from-primary to-primary-light rounded-b-full"></span></c:if>
            <span class="material-symbols-outlined text-[22px] ${param.activeTab == 'profile' ? 'filled' : ''}">person</span>
            <span class="text-[10px] font-semibold">Profile</span>
        </a>
    </div>
</div>
