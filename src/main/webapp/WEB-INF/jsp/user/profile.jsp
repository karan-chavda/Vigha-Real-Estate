<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - Profile</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-3xl">
    <!-- Profile Header -->
    <div class="bg-gradient-to-br from-primary via-primary-dark to-teal-900 w-full rounded-2xl p-6 mb-6 text-white relative overflow-hidden animate-fade-in">
        <div class="absolute top-0 right-0 -mr-12 -mt-12 w-40 h-40 bg-white opacity-5 rounded-full blur-3xl"></div>
        <div class="flex items-center gap-4 relative z-10">
            <div class="relative group">
                <div class="w-20 h-20 bg-white/20 rounded-2xl flex items-center justify-center text-2xl font-extrabold overflow-hidden">
                    <c:choose>
                        <c:when test="${not empty user.profileImage}">
                            <img src="${pageContext.request.contextPath}/uploads/${user.profileImage}" class="w-20 h-20 object-cover rounded-2xl" alt=""/>
                        </c:when>
                        <c:otherwise>${user.initials}</c:otherwise>
                    </c:choose>
                </div>
                <form id="imgForm" action="${pageContext.request.contextPath}/user/profile" method="post" enctype="multipart/form-data" class="absolute inset-0">
                    <input type="hidden" name="_csrf" value="${_csrf}"/>
                    <input type="hidden" name="action" value="uploadImage"/>
                    <input type="file" name="profileImage" accept="image/*" class="absolute inset-0 opacity-0 cursor-pointer" onchange="this.form.submit()"/>
                    <div class="absolute inset-0 bg-black/40 rounded-2xl flex items-center justify-center opacity-0 group-hover:opacity-100 transition-opacity">
                        <span class="material-symbols-outlined text-white text-xl">camera_alt</span>
                    </div>
                </form>
            </div>
            <div>
                <h1 class="text-2xl font-extrabold">${user.firstName} ${user.lastName}</h1>
                <p class="text-white/70 text-sm mt-0.5">${user.email}</p>
                <div class="flex items-center gap-2 mt-2">
                    <span class="glass px-2.5 py-0.5 rounded-lg text-xs font-bold">${user.roleName}</span>
                    <span class="text-xs text-white/60">Member since <fmt:formatDate value="${user.createdAt}" pattern="MMM yyyy"/></span>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick Links -->
    <div class="grid grid-cols-3 gap-3 mb-6 animate-slide-up">
        <a href="${pageContext.request.contextPath}/user/my-properties" class="bg-white dark:bg-surface-dark p-4 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 text-center card-hover">
            <span class="text-2xl font-extrabold text-primary">${propertyCount}</span>
            <p class="text-[10px] font-bold text-slate-500 uppercase mt-1">Properties</p>
        </a>
        <a href="${pageContext.request.contextPath}/user/notifications" class="bg-white dark:bg-surface-dark p-4 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 text-center card-hover">
            <span class="text-2xl font-extrabold text-accent">${unreadNotifs}</span>
            <p class="text-[10px] font-bold text-slate-500 uppercase mt-1">Notifications</p>
        </a>
        <a href="${pageContext.request.contextPath}/user/chat" class="bg-white dark:bg-surface-dark p-4 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 text-center card-hover">
            <span class="text-2xl font-extrabold text-emerald-600">${unreadMessages}</span>
            <p class="text-[10px] font-bold text-slate-500 uppercase mt-1">Messages</p>
        </a>
    </div>

    <!-- Edit Profile -->
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 mb-4 animate-slide-up" style="animation-delay:0.1s">
        <h3 class="text-base font-extrabold text-slate-800 dark:text-white mb-4 flex items-center gap-2">
            <span class="material-symbols-outlined text-primary">edit</span> Edit Profile
        </h3>
        <form action="${pageContext.request.contextPath}/user/profile" method="post">
            <input type="hidden" name="_csrf" value="${_csrf}"/>
            <input type="hidden" name="action" value="updateProfile"/>
            <div class="space-y-3">
                <div class="grid grid-cols-2 gap-3">
                    <div><label class="block text-xs font-bold text-slate-500 mb-1">First Name</label><input name="firstName" value="${user.firstName}" class="input-field" required/></div>
                    <div><label class="block text-xs font-bold text-slate-500 mb-1">Last Name</label><input name="lastName" value="${user.lastName}" class="input-field" required/></div>
                </div>
                <div><label class="block text-xs font-bold text-slate-500 mb-1">Mobile</label><input name="mobile" value="${user.mobile}" class="input-field" maxlength="10"/></div>
                <button type="submit" class="btn-primary w-full justify-center"><span class="material-symbols-outlined text-lg">save</span> Save Changes</button>
            </div>
        </form>
    </div>

    <!-- Change Password -->
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 mb-4 animate-slide-up" style="animation-delay:0.15s">
        <h3 class="text-base font-extrabold text-slate-800 dark:text-white mb-4 flex items-center gap-2">
            <span class="material-symbols-outlined text-primary">lock</span> Change Password
        </h3>
        <form action="${pageContext.request.contextPath}/user/profile" method="post" onsubmit="return validatePwdChange()">
            <input type="hidden" name="_csrf" value="${_csrf}"/>
            <input type="hidden" name="action" value="changePassword"/>
            <div class="space-y-3">
                <div>
                    <label class="block text-xs font-bold text-slate-500 mb-1">New Password</label>
                    <div class="relative">
                        <input id="newPwd" name="newPassword" type="password" class="input-field pr-11" placeholder="Min 6 characters" required/>
                        <button type="button" class="absolute inset-y-0 right-0 pr-3 flex items-center" onclick="togglePwdVis('newPwd', this)">
                            <span class="material-symbols-outlined text-slate-400 text-[20px] hover:text-primary transition-colors">visibility</span>
                        </button>
                    </div>
                    <span class="error-text" id="newPwdErr"></span>
                </div>
                <div>
                    <label class="block text-xs font-bold text-slate-500 mb-1">Confirm Password</label>
                    <div class="relative">
                        <input id="confirmPwd" type="password" class="input-field pr-11" placeholder="Repeat password" required/>
                        <button type="button" class="absolute inset-y-0 right-0 pr-3 flex items-center" onclick="togglePwdVis('confirmPwd', this)">
                            <span class="material-symbols-outlined text-slate-400 text-[20px] hover:text-primary transition-colors">visibility</span>
                        </button>
                    </div>
                    <span class="error-text" id="confirmPwdErr"></span>
                </div>
                <button type="submit" class="btn-primary w-full justify-center"><span class="material-symbols-outlined text-lg">key</span> Update Password</button>
            </div>
        </form>
    </div>

    <!-- Settings -->
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden animate-slide-up" style="animation-delay:0.2s">
        <a href="${pageContext.request.contextPath}/user/sell/step1" class="px-6 py-4 flex items-center justify-between border-b border-slate-100 dark:border-slate-800 hover:bg-slate-50/50 dark:hover:bg-slate-800/50 transition-colors">
            <div class="flex items-center gap-3"><span class="material-symbols-outlined text-primary">add_home</span><span class="text-sm font-bold text-slate-700 dark:text-slate-200">List New Property</span></div>
            <span class="material-symbols-outlined text-slate-400 text-lg">chevron_right</span>
        </a>
        <a href="${pageContext.request.contextPath}/user/buy/step1" class="px-6 py-4 flex items-center justify-between border-b border-slate-100 dark:border-slate-800 hover:bg-slate-50/50 dark:hover:bg-slate-800/50 transition-colors">
            <div class="flex items-center gap-3"><span class="material-symbols-outlined text-accent">search</span><span class="text-sm font-bold text-slate-700 dark:text-slate-200">Create Buy Request</span></div>
            <span class="material-symbols-outlined text-slate-400 text-lg">chevron_right</span>
        </a>
        <a href="${pageContext.request.contextPath}/logout" class="px-6 py-4 flex items-center justify-between hover:bg-red-50 dark:hover:bg-red-900/10 transition-colors">
            <div class="flex items-center gap-3"><span class="material-symbols-outlined text-red-500">logout</span><span class="text-sm font-bold text-red-500">Sign Out</span></div>
            <span class="material-symbols-outlined text-red-400 text-lg">chevron_right</span>
        </a>
    </div>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="profile"/></jsp:include>
<script>
function togglePwdVis(inputId, btn) {
    var input = document.getElementById(inputId);
    var icon = btn.querySelector('.material-symbols-outlined');
    if (input.type === 'password') { input.type = 'text'; icon.textContent = 'visibility_off'; icon.classList.add('text-primary'); icon.classList.remove('text-slate-400'); }
    else { input.type = 'password'; icon.textContent = 'visibility'; icon.classList.remove('text-primary'); icon.classList.add('text-slate-400'); }
}
function validatePwdChange(){
    var ok = true;
    var p = document.getElementById('newPwd'), c = document.getElementById('confirmPwd');
    if (!validatePassword(p.value)) { 
        document.getElementById('newPwdErr').textContent='Min 6 characters'; document.getElementById('newPwdErr').classList.add('visible'); p.classList.add('field-error'); ok=false; 
    } else { document.getElementById('newPwdErr').classList.remove('visible'); p.classList.remove('field-error'); }
    if (p.value !== c.value) { 
        document.getElementById('confirmPwdErr').textContent="Passwords don't match"; document.getElementById('confirmPwdErr').classList.add('visible'); c.classList.add('field-error'); ok=false; 
    } else { document.getElementById('confirmPwdErr').classList.remove('visible'); c.classList.remove('field-error'); }
    return ok;
}
</script>
</body></html>
