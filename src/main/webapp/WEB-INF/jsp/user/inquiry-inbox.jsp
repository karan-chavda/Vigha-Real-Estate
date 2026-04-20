<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - Inquiry Inbox</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-5xl">
    <div class="flex items-center justify-between mb-6 animate-fade-in">
        <div>
            <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white flex items-center gap-2">
                <span class="material-symbols-outlined text-primary text-2xl filled">inbox</span>Inquiry Inbox
                <c:if test="${newCount > 0}"><span class="bg-red-500 text-white text-xs font-bold rounded-full px-2 py-0.5">${newCount} new</span></c:if>
            </h1>
        </div>
        <a href="${pageContext.request.contextPath}/user/inquiries/sent" class="px-3 py-2 border border-slate-200 dark:border-slate-700 rounded-xl text-xs font-bold text-slate-600 hover:border-primary/50 flex items-center gap-1">
            <span class="material-symbols-outlined text-sm">send</span>Sent
        </a>
    </div>

    <c:choose>
        <c:when test="${not empty inquiries}">
            <div class="space-y-3">
                <c:forEach var="inq" items="${inquiries}">
                    <div class="bg-white dark:bg-surface-dark rounded-2xl p-4 border border-slate-100 dark:border-slate-700 shadow-sm animate-slide-up ${inq.status == 'NEW' ? 'border-l-4 border-l-primary' : ''}">
                        <div class="flex items-start justify-between">
                            <div>
                                <h3 class="font-bold text-slate-800 dark:text-white">${inq.senderName}</h3>
                                <p class="text-xs text-slate-500">${inq.senderEmail}<c:if test="${not empty inq.phone}"> • ${inq.phone}</c:if></p>
                            </div>
                            <div class="flex items-center gap-2">
                                <c:choose>
                                    <c:when test="${inq.status == 'NEW'}"><span class="px-2 py-0.5 bg-primary/10 text-primary text-[10px] font-bold rounded-full">New</span></c:when>
                                    <c:when test="${inq.status == 'RESPONDED'}"><span class="px-2 py-0.5 bg-emerald-100 text-emerald-700 text-[10px] font-bold rounded-full">Responded</span></c:when>
                                    <c:when test="${inq.status == 'CLOSED'}"><span class="px-2 py-0.5 bg-slate-100 text-slate-600 text-[10px] font-bold rounded-full">Closed</span></c:when>
                                </c:choose>
                                <span class="text-[10px] text-slate-400"><fmt:formatDate value="${inq.createdAt}" pattern="MMM dd, h:mm a"/></span>
                            </div>
                        </div>
                        <p class="text-xs text-primary font-bold mt-2 flex items-center gap-1">
                            <span class="material-symbols-outlined text-[14px]">home</span>Re: ${inq.propertyName}
                        </p>
                        <p class="text-sm text-slate-600 dark:text-slate-400 mt-2 bg-slate-50 dark:bg-background-dark rounded-xl p-3">${inq.message}</p>
                        <div class="flex items-center gap-2 mt-3">
                            <c:if test="${inq.status == 'NEW'}">
                                <form action="${pageContext.request.contextPath}/user/inquiries/updateStatus" method="post" class="inline">
                                    <input type="hidden" name="_csrf" value="${_csrf}"/>
                                    <input type="hidden" name="inquiryId" value="${inq.inquiryId}"/>
                                    <input type="hidden" name="status" value="RESPONDED"/>
                                    <button class="px-3 py-1.5 bg-primary/10 text-primary text-xs font-bold rounded-lg hover:bg-primary/20 transition-all">Mark Responded</button>
                                </form>
                            </c:if>
                            <form action="${pageContext.request.contextPath}/user/inquiries/updateStatus" method="post" class="inline">
                                <input type="hidden" name="_csrf" value="${_csrf}"/>
                                <input type="hidden" name="inquiryId" value="${inq.inquiryId}"/>
                                <input type="hidden" name="status" value="CLOSED"/>
                                <button class="px-3 py-1.5 bg-slate-100 dark:bg-slate-800 text-slate-600 text-xs font-bold rounded-lg hover:bg-slate-200 transition-all">Close</button>
                            </form>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="flex flex-col items-center justify-center py-20 text-center animate-fade-in">
                <div class="w-20 h-20 bg-slate-100 dark:bg-slate-800 rounded-3xl flex items-center justify-center mb-4">
                    <span class="material-symbols-outlined text-slate-300 text-5xl">mail</span>
                </div>
                <h3 class="text-lg font-bold text-slate-700 dark:text-slate-300">No inquiries yet</h3>
                <p class="text-sm text-slate-500 mt-1">When buyers inquire about your properties, they'll appear here</p>
            </div>
        </c:otherwise>
    </c:choose>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="profile"/></jsp:include>
</body></html>
