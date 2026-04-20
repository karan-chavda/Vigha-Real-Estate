<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha - Dashboard</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
    <main class="flex-grow container mx-auto px-4 py-6 max-w-5xl">
        <!-- Hero Welcome -->
        <div class="bg-gradient-to-br from-primary via-primary-dark to-teal-900 w-full rounded-2xl p-8 mb-6 text-white shadow-xl relative overflow-hidden animate-fade-in">
            <div class="absolute top-0 right-0 -mr-12 -mt-12 w-40 h-40 bg-white opacity-5 rounded-full blur-3xl"></div>
            <div class="absolute bottom-0 left-0 -ml-8 -mb-8 w-28 h-28 bg-primary-light opacity-10 rounded-full blur-2xl"></div>
            <div class="absolute top-1/2 right-8 w-20 h-20 bg-accent opacity-5 rounded-full blur-xl"></div>
            <div class="relative z-10 flex items-center justify-between">
                <div>
                    <h1 class="text-2xl md:text-3xl font-extrabold flex items-center gap-2 mb-1">Welcome back, ${user.firstName}! 👋</h1>
                    <div class="flex items-center gap-2 text-white/80 mt-1">
                        <span class="glass px-2.5 py-0.5 rounded-lg text-xs font-semibold">${user.roleName}</span>
                        <span class="text-sm">Your property dashboard</span>
                    </div>
                </div>
                <div class="hidden md:flex items-center gap-3">
                    <a href="${pageContext.request.contextPath}/user/sell/step1" class="bg-white/15 hover:bg-white/25 backdrop-blur-sm px-4 py-2.5 rounded-xl text-sm font-bold transition-all flex items-center gap-2 border border-white/20">
                        <span class="material-symbols-outlined text-lg">add_home</span> List Property
                    </a>
                    <a href="${pageContext.request.contextPath}/user/buy/step1" class="bg-accent/90 hover:bg-accent px-4 py-2.5 rounded-xl text-sm font-bold text-slate-900 transition-all flex items-center gap-2">
                        <span class="material-symbols-outlined text-lg">search</span> Find Property
                    </a>
                </div>
            </div>
        </div>

        <!-- Quick Action Cards (Mobile) -->
        <div class="grid grid-cols-2 gap-3 mb-6 md:hidden animate-slide-up">
            <a href="${pageContext.request.contextPath}/user/sell/step1" class="bg-white dark:bg-surface-dark p-4 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 flex flex-col items-center gap-2 card-hover">
                <div class="w-12 h-12 bg-primary/10 rounded-xl flex items-center justify-center">
                    <span class="material-symbols-outlined text-primary text-2xl">add_home</span>
                </div>
                <span class="text-sm font-bold text-slate-700 dark:text-slate-200">Sell</span>
            </a>
            <a href="${pageContext.request.contextPath}/user/buy/step1" class="bg-white dark:bg-surface-dark p-4 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 flex flex-col items-center gap-2 card-hover">
                <div class="w-12 h-12 bg-accent/10 rounded-xl flex items-center justify-center">
                    <span class="material-symbols-outlined text-accent text-2xl">search</span>
                </div>
                <span class="text-sm font-bold text-slate-700 dark:text-slate-200">Buy</span>
            </a>
        </div>

        <!-- Flash Message -->
        <c:if test="${not empty sessionScope.flash}">
            <div class="mb-4 p-3 bg-primary/10 border border-primary/20 rounded-xl text-sm font-medium text-primary flex items-center gap-2 animate-fade-in">
                <span class="material-symbols-outlined text-lg">check_circle</span>${sessionScope.flash}
            </div>
            <c:remove var="flash" scope="session"/>
        </c:if>

        <!-- Quick Action Cards (Mobile) -->
        <div class="grid grid-cols-2 gap-3 mb-6 md:hidden animate-slide-up">
            <a href="${pageContext.request.contextPath}/user/sell/step1" class="bg-white dark:bg-surface-dark p-4 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 flex flex-col items-center gap-2 card-hover">
                <div class="w-12 h-12 bg-primary/10 rounded-xl flex items-center justify-center">
                    <span class="material-symbols-outlined text-primary text-2xl">add_home</span>
                </div>
                <span class="text-sm font-bold text-slate-700 dark:text-slate-200">Sell</span>
            </a>
            <a href="${pageContext.request.contextPath}/user/buy/step1" class="bg-white dark:bg-surface-dark p-4 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 flex flex-col items-center gap-2 card-hover">
                <div class="w-12 h-12 bg-accent/10 rounded-xl flex items-center justify-center">
                    <span class="material-symbols-outlined text-accent text-2xl">search</span>
                </div>
                <span class="text-sm font-bold text-slate-700 dark:text-slate-200">Buy</span>
            </a>
        </div>

        <!-- Stats -->
        <div class="grid grid-cols-4 gap-3 mb-6 animate-slide-up" style="animation-delay:0.1s">
            <div class="bg-white dark:bg-surface-dark p-4 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 text-center card-hover">
                <p class="text-2xl md:text-3xl font-extrabold text-primary mb-0.5">${forSaleCount}</p>
                <p class="text-[10px] md:text-xs text-slate-500 dark:text-slate-400 font-bold uppercase tracking-wider">For Sale</p>
            </div>
            <div class="bg-white dark:bg-surface-dark p-4 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 text-center card-hover">
                <p class="text-2xl md:text-3xl font-extrabold text-accent mb-0.5">${lookingForCount}</p>
                <p class="text-[10px] md:text-xs text-slate-500 dark:text-slate-400 font-bold uppercase tracking-wider">Looking For</p>
            </div>
            <div class="bg-white dark:bg-surface-dark p-4 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 text-center card-hover">
                <p class="text-2xl md:text-3xl font-extrabold text-emerald-600 mb-0.5">${matchCount}</p>
                <p class="text-[10px] md:text-xs text-slate-500 dark:text-slate-400 font-bold uppercase tracking-wider">Matches</p>
            </div>
            <div class="bg-white dark:bg-surface-dark p-4 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 text-center card-hover">
                <p class="text-2xl md:text-3xl font-extrabold text-red-500 mb-0.5">${favoriteCount}</p>
                <p class="text-[10px] md:text-xs text-slate-500 dark:text-slate-400 font-bold uppercase tracking-wider">Favorites</p>
            </div>
        </div>

        <!-- Quick Links to Advanced Features -->
        <div class="grid grid-cols-3 md:grid-cols-6 gap-2 mb-6 animate-slide-up" style="animation-delay:0.12s">
            <a href="${pageContext.request.contextPath}/user/inquiries/inbox" class="relative bg-white dark:bg-surface-dark p-3 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 flex flex-col items-center gap-1.5 card-hover text-center">
                <span class="material-symbols-outlined text-blue-600 text-xl">inbox</span>
                <span class="text-[10px] font-bold text-slate-600 dark:text-slate-400">Inquiries</span>
                <c:if test="${newInquiries > 0}"><span class="absolute -top-1 -right-1 bg-red-500 text-white text-[9px] font-bold rounded-full w-5 h-5 flex items-center justify-center">${newInquiries}</span></c:if>
            </a>
            <a href="${pageContext.request.contextPath}/user/visits/my-visits" class="relative bg-white dark:bg-surface-dark p-3 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 flex flex-col items-center gap-1.5 card-hover text-center">
                <span class="material-symbols-outlined text-amber-600 text-xl">event</span>
                <span class="text-[10px] font-bold text-slate-600 dark:text-slate-400">Visits</span>
                <c:if test="${pendingVisits > 0}"><span class="absolute -top-1 -right-1 bg-amber-500 text-white text-[9px] font-bold rounded-full w-5 h-5 flex items-center justify-center">${pendingVisits}</span></c:if>
            </a>
            <a href="${pageContext.request.contextPath}/user/negotiations/list" class="bg-white dark:bg-surface-dark p-3 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 flex flex-col items-center gap-1.5 card-hover text-center">
                <span class="material-symbols-outlined text-violet-600 text-xl">handshake</span>
                <span class="text-[10px] font-bold text-slate-600 dark:text-slate-400">Offers</span>
            </a>
            <a href="${pageContext.request.contextPath}/user/market-insights" class="bg-white dark:bg-surface-dark p-3 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 flex flex-col items-center gap-1.5 card-hover text-center">
                <span class="material-symbols-outlined text-emerald-600 text-xl">insights</span>
                <span class="text-[10px] font-bold text-slate-600 dark:text-slate-400">Insights</span>
            </a>
            <a href="${pageContext.request.contextPath}/user/saved-searches/" class="bg-white dark:bg-surface-dark p-3 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 flex flex-col items-center gap-1.5 card-hover text-center">
                <span class="material-symbols-outlined text-teal-600 text-xl">bookmark</span>
                <span class="text-[10px] font-bold text-slate-600 dark:text-slate-400">Saved</span>
            </a>
            <a href="${pageContext.request.contextPath}/user/favorites" class="bg-white dark:bg-surface-dark p-3 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 flex flex-col items-center gap-1.5 card-hover text-center">
                <span class="material-symbols-outlined text-red-500 text-xl filled">favorite</span>
                <span class="text-[10px] font-bold text-slate-600 dark:text-slate-400">Wishlist</span>
            </a>
        </div>

        <!-- Recommendations Section -->
        <c:if test="${not empty recommendations}">
        <div class="mb-6 animate-slide-up" style="animation-delay:0.15s">
            <div class="flex items-center justify-between mb-4">
                <h2 class="text-lg font-extrabold text-slate-800 dark:text-white flex items-center gap-2">
                    <span class="material-symbols-outlined text-accent text-xl filled">auto_awesome</span>
                    Recommended For You
                </h2>
                <a href="${pageContext.request.contextPath}/user/browse" class="text-xs font-bold text-primary hover:underline">See All</a>
            </div>
            <div class="flex gap-4 overflow-x-auto pb-2 custom-scrollbar -mx-1 px-1">
                <c:forEach var="rec" items="${recommendations}">
                <a href="${pageContext.request.contextPath}/user/browse/view?id=${rec.propertyId}" class="min-w-[260px] max-w-[260px] bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden card-hover flex-shrink-0">
                    <div class="h-32 bg-gradient-to-br from-slate-200 to-slate-300 dark:from-slate-700 dark:to-slate-600 relative flex items-center justify-center">
                        <c:choose>
                            <c:when test="${not empty rec.imagePaths}">
                                <img src="${pageContext.request.contextPath}/uploads/${rec.imagePaths[0]}" class="w-full h-32 object-cover" alt=""/>
                            </c:when>
                            <c:otherwise>
                                <span class="material-symbols-outlined text-slate-400 dark:text-slate-500 text-5xl">landscape</span>
                            </c:otherwise>
                        </c:choose>
                        <span class="absolute top-2 left-2 bg-primary/90 text-white text-[10px] font-bold px-2 py-0.5 rounded-lg backdrop-blur-sm">${rec.landTypeName}</span>
                        <span class="absolute top-2 right-2 bg-black/40 text-white text-[10px] font-medium px-2 py-0.5 rounded-lg backdrop-blur-sm flex items-center gap-1">
                            <span class="material-symbols-outlined text-[12px]">visibility</span>${rec.viewCount}
                        </span>
                    </div>
                    <div class="p-3">
                        <h3 class="font-bold text-sm text-slate-800 dark:text-white truncate">${rec.propertyName}</h3>
                        <p class="text-xs text-slate-500 dark:text-slate-400 mt-0.5 flex items-center gap-1">
                            <span class="material-symbols-outlined text-[14px]">location_on</span>
                            ${rec.locationDisplay}
                        </p>
                        <p class="text-sm font-extrabold text-primary mt-1">${rec.formattedPrice}</p>
                        <div class="flex items-center justify-between mt-1.5">
                            <div class="flex items-center gap-1.5">
                                <div class="w-5 h-5 bg-primary/10 rounded-full flex items-center justify-center text-[8px] font-bold text-primary">${rec.ownerInitials}</div>
                                <span class="text-[11px] text-slate-500">${rec.ownerName}</span>
                            </div>
                        </div>
                    </div>
                </a>
                </c:forEach>
            </div>
        </div>
        </c:if>

        <!-- My Properties -->
        <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden mb-6 animate-slide-up" style="animation-delay:0.2s">
            <div class="px-6 py-4 border-b border-slate-100 dark:border-slate-800 flex items-center justify-between">
                <h2 class="text-base font-extrabold text-slate-800 dark:text-slate-200 flex items-center gap-2">
                    <span class="material-symbols-outlined text-primary text-xl">real_estate_agent</span>
                    My Properties
                </h2>
                <a href="${pageContext.request.contextPath}/user/my-properties" class="text-xs font-bold text-primary hover:underline">View All</a>
            </div>
            <c:choose>
                <c:when test="${not empty properties}">
                    <div class="divide-y divide-slate-100 dark:divide-slate-800">
                        <c:forEach var="prop" items="${properties}" end="4">
                            <a href="${pageContext.request.contextPath}/user/browse/view?id=${prop.propertyId}" class="px-6 py-4 flex items-center justify-between hover:bg-slate-50/50 dark:hover:bg-slate-800/50 transition-colors block">
                                <div class="flex-1 min-w-0">
                                    <p class="font-bold text-slate-800 dark:text-slate-200 text-sm truncate">${prop.propertyName}</p>
                                    <p class="text-xs text-slate-500 mt-0.5">${prop.landTypeName} &bull; ${prop.locationDisplay}</p>
                                </div>
                                <span class="status-badge status-${prop.status == 'ACTIVE' ? 'active' : prop.status == 'PENDING' ? 'pending' : 'sold'} ml-3">${prop.status}</span>
                            </a>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="h-48 flex flex-col items-center justify-center text-center p-6">
                        <div class="w-14 h-14 bg-slate-100 dark:bg-slate-800 rounded-2xl flex items-center justify-center mb-3">
                            <span class="material-symbols-outlined text-slate-400 text-3xl">inventory_2</span>
                        </div>
                        <h4 class="text-sm font-bold text-slate-700 dark:text-slate-300 mb-1">No properties yet</h4>
                        <p class="text-xs text-slate-500 mb-3">Start by listing your first property</p>
                        <a href="${pageContext.request.contextPath}/user/sell/step1" class="text-primary font-bold text-xs hover:underline">+ Add Property</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Recently Viewed -->
        <c:if test="${not empty recentlyViewed}">
        <div class="mb-6 animate-slide-up" style="animation-delay:0.22s">
            <div class="flex items-center justify-between mb-3">
                <h2 class="text-base font-extrabold text-slate-800 dark:text-white flex items-center gap-2">
                    <span class="material-symbols-outlined text-blue-500 text-xl">history</span>Recently Viewed
                </h2>
            </div>
            <div class="flex gap-3 overflow-x-auto pb-2 custom-scrollbar -mx-1 px-1">
                <c:forEach var="rv" items="${recentlyViewed}">
                    <a href="${pageContext.request.contextPath}/user/browse/view?id=${rv.propertyId}" class="min-w-[200px] max-w-[200px] bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden card-hover flex-shrink-0">
                        <div class="h-24 bg-gradient-to-br from-slate-200 to-slate-300 dark:from-slate-700 dark:to-slate-600 flex items-center justify-center">
                            <c:choose>
                                <c:when test="${not empty rv.imagePaths}"><img src="${pageContext.request.contextPath}/uploads/${rv.imagePaths[0]}" class="w-full h-24 object-cover" alt=""/></c:when>
                                <c:otherwise><span class="material-symbols-outlined text-slate-400 text-3xl">landscape</span></c:otherwise>
                            </c:choose>
                        </div>
                        <div class="p-2.5">
                            <h3 class="font-bold text-xs text-slate-800 dark:text-white truncate">${rv.propertyName}</h3>
                            <p class="text-[10px] text-slate-500 mt-0.5 truncate">${rv.locationDisplay}</p>
                        </div>
                    </a>
                </c:forEach>
            </div>
        </div>
        </c:if>

        <!-- Recent Activity -->
        <c:if test="${not empty recentActivity}">
        <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden animate-slide-up" style="animation-delay:0.25s">
            <div class="px-6 py-4 border-b border-slate-100 dark:border-slate-800">
                <h2 class="text-base font-extrabold text-slate-800 dark:text-slate-200 flex items-center gap-2">
                    <span class="material-symbols-outlined text-primary text-xl">history</span>
                    Recent Activity
                </h2>
            </div>
            <div class="divide-y divide-slate-100 dark:divide-slate-800">
                <c:forEach var="act" items="${recentActivity}">
                    <div class="px-6 py-3 flex items-center gap-3">
                        <div class="w-8 h-8 rounded-full bg-primary/10 flex items-center justify-center flex-shrink-0">
                            <span class="material-symbols-outlined text-primary text-[16px]">
                                <c:choose>
                                    <c:when test="${act.action == 'LOGIN'}">login</c:when>
                                    <c:when test="${act.action == 'LOGOUT'}">logout</c:when>
                                    <c:when test="${act.action == 'CREATE_PROPERTY'}">add_home</c:when>
                                    <c:when test="${act.action == 'VIEW_PROPERTY'}">visibility</c:when>
                                    <c:when test="${act.action == 'SEND_MESSAGE'}">chat</c:when>
                                    <c:otherwise>schedule</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        <div class="flex-1 min-w-0">
                            <p class="text-sm text-slate-700 dark:text-slate-300 truncate">${act.description}</p>
                            <p class="text-[11px] text-slate-400"><fmt:formatDate value="${act.createdAt}" pattern="MMM dd, hh:mm a"/></p>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
        </c:if>
    </main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp">
    <jsp:param name="activeTab" value="dashboard"/>
</jsp:include>
</body>
</html>
