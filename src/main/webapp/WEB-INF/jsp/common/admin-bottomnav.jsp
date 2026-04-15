<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- param: activeTab = dashboard|properties|users --%>
<div class="fixed bottom-0 left-0 right-0 bg-white dark:bg-slate-900 border-t border-slate-200 dark:border-slate-800 z-50 shadow-[0_-4px_6px_-1px_rgba(0,0,0,0.05)]">
    <div class="flex items-center justify-around px-2 py-2 max-w-5xl mx-auto">
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="flex flex-col items-center justify-center gap-1 w-full py-1 transition-colors group relative ${param.activeTab == 'dashboard' ? 'text-primary' : 'text-slate-400 hover:text-primary'}">
            <c:if test="${param.activeTab == 'dashboard'}"><span class="absolute top-0 w-8 h-0.5 bg-primary rounded-b-md"></span></c:if>
            <span class="material-symbols-outlined text-[24px] group-hover:scale-110 transition-transform ${param.activeTab == 'dashboard' ? 'filled' : ''}">dashboard</span>
            <span class="text-[10px] ${param.activeTab == 'dashboard' ? 'font-semibold' : 'font-medium'}">Dashboard</span>
        </a>
        <a href="${pageContext.request.contextPath}/admin/properties" class="flex flex-col items-center justify-center gap-1 w-full py-1 transition-colors group relative ${param.activeTab == 'properties' ? 'text-primary' : 'text-slate-400 hover:text-primary'}">
            <c:if test="${param.activeTab == 'properties'}"><span class="absolute top-0 w-8 h-0.5 bg-primary rounded-b-md"></span></c:if>
            <span class="material-symbols-outlined text-[24px] group-hover:scale-110 transition-transform ${param.activeTab == 'properties' ? 'filled' : ''}">real_estate_agent</span>
            <span class="text-[10px] ${param.activeTab == 'properties' ? 'font-semibold' : 'font-medium'}">Properties</span>
        </a>
        <a href="${pageContext.request.contextPath}/admin/users" class="flex flex-col items-center justify-center gap-1 w-full py-1 transition-colors group relative ${param.activeTab == 'users' ? 'text-primary' : 'text-slate-400 hover:text-primary'}">
            <c:if test="${param.activeTab == 'users'}"><span class="absolute top-0 w-8 h-0.5 bg-primary rounded-b-md"></span></c:if>
            <span class="material-symbols-outlined text-[24px] group-hover:scale-110 transition-transform ${param.activeTab == 'users' ? 'filled' : ''}">group</span>
            <span class="text-[10px] ${param.activeTab == 'users' ? 'font-semibold' : 'font-medium'}">Users</span>
        </a>
        <a href="${pageContext.request.contextPath}/admin/activity-log" class="flex flex-col items-center justify-center gap-1 w-full py-1 transition-colors group relative ${param.activeTab == 'activity' ? 'text-primary' : 'text-slate-400 hover:text-primary'}">
            <c:if test="${param.activeTab == 'activity'}"><span class="absolute top-0 w-8 h-0.5 bg-primary rounded-b-md"></span></c:if>
            <span class="material-symbols-outlined text-[24px] group-hover:scale-110 transition-transform ${param.activeTab == 'activity' ? 'filled' : ''}">history</span>
            <span class="text-[10px] ${param.activeTab == 'activity' ? 'font-semibold' : 'font-medium'}">Activity</span>
        </a>
    </div>
</div>
