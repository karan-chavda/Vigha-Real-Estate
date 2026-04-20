<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha — Settings</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4 pb-24">
    <div class="w-full max-w-[700px] space-y-6 animate-fade-in">
        <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white">Settings</h1>

        <!-- Flash message -->
        <c:if test="${not empty sessionScope.flash}">
            <div class="p-4 bg-primary/10 border border-primary/20 rounded-xl text-sm font-bold text-primary flex items-center gap-2">
                <span class="material-symbols-outlined text-[18px]">info</span> ${sessionScope.flash}
            </div>
            <c:remove var="flash" scope="session"/>
        </c:if>

        <!-- Appearance -->
        <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6">
            <h2 class="text-lg font-extrabold mb-4 flex items-center gap-2">
                <span class="material-symbols-outlined text-primary">palette</span> Appearance
            </h2>
            <div class="flex items-center justify-between">
                <div>
                    <p class="text-sm font-bold text-slate-700 dark:text-slate-300">Dark Mode</p>
                    <p class="text-xs text-slate-500">Switch between light and dark themes</p>
                </div>
                <label class="relative inline-flex items-center cursor-pointer">
                    <input type="checkbox" id="themeToggle" class="sr-only peer"
                        ${sessionScope.loggedInUser.preferredTheme == 'dark' ? 'checked' : ''}/>
                    <div class="w-11 h-6 bg-slate-300 peer-focus:ring-2 peer-focus:ring-primary/30 rounded-full peer
                                peer-checked:after:translate-x-full after:content-[''] after:absolute after:top-0.5
                                after:left-[2px] after:bg-white after:rounded-full after:h-5 after:w-5 after:transition-all
                                peer-checked:bg-primary"></div>
                </label>
            </div>
        </div>

        <!-- Change Password -->
        <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6">
            <h2 class="text-lg font-extrabold mb-4 flex items-center gap-2">
                <span class="material-symbols-outlined text-primary">lock</span> Change Password
            </h2>
            <form action="${pageContext.request.contextPath}/user/settings" method="post" id="pwForm">
                <input type="hidden" name="_csrf" value="${_csrf}"/>
                <input type="hidden" name="action" value="change-password"/>
                <div class="space-y-4">
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Current Password</label>
                        <input type="password" name="currentPassword" class="input-field" required placeholder="Enter current password"/>
                    </div>
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">New Password</label>
                        <input type="password" name="newPassword" id="newPw" class="input-field" required placeholder="Min 8 characters, 1 uppercase, 1 number" oninput="checkStrength(this.value)"/>
                        <!-- Strength meter -->
                        <div class="flex gap-1 mt-2">
                            <div class="h-1 flex-1 rounded-full bg-slate-200 dark:bg-slate-700" id="str1"></div>
                            <div class="h-1 flex-1 rounded-full bg-slate-200 dark:bg-slate-700" id="str2"></div>
                            <div class="h-1 flex-1 rounded-full bg-slate-200 dark:bg-slate-700" id="str3"></div>
                            <div class="h-1 flex-1 rounded-full bg-slate-200 dark:bg-slate-700" id="str4"></div>
                        </div>
                        <p class="text-xs mt-1" id="strText"></p>
                    </div>
                    <div>
                        <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Confirm New Password</label>
                        <input type="password" name="confirmPassword" id="confirmPw" class="input-field" required placeholder="Re-enter new password"/>
                        <span class="error-text" id="matchErr">Passwords do not match</span>
                    </div>
                </div>
                <button type="submit" class="mt-5 px-6 py-2.5 rounded-xl bg-primary hover:bg-primary-dark text-white font-bold text-sm transition-all shadow-md">
                    Update Password
                </button>
            </form>
        </div>

        <!-- Danger Zone -->
        <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-red-200 dark:border-red-500/20 p-6">
            <h2 class="text-lg font-extrabold mb-2 flex items-center gap-2 text-red-600 dark:text-red-400">
                <span class="material-symbols-outlined">warning</span> Danger Zone
            </h2>
            <p class="text-sm text-slate-600 dark:text-slate-400 mb-4">Permanently delete your account and all associated data. This action cannot be undone.</p>
            <button type="button" onclick="document.getElementById('deleteModal').classList.remove('hidden')"
                class="px-6 py-2.5 rounded-xl bg-red-50 hover:bg-red-100 dark:bg-red-500/10 dark:hover:bg-red-500/20 text-red-600 font-bold text-sm border border-red-200 dark:border-red-500/30 transition-all">
                Delete My Account
            </button>
        </div>
    </div>
</main>

<!-- Delete Account Modal -->
<div id="deleteModal" class="hidden fixed inset-0 z-50 flex items-center justify-center bg-black/50 backdrop-blur-sm">
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-2xl p-8 max-w-md w-full mx-4 animate-slide-up">
        <h3 class="text-xl font-extrabold text-red-600 mb-2">Delete Account</h3>
        <p class="text-sm text-slate-600 dark:text-slate-400 mb-5">Enter your password to confirm. All your properties, favorites, and data will be permanently removed.</p>
        <form action="${pageContext.request.contextPath}/user/settings" method="post">
            <input type="hidden" name="_csrf" value="${_csrf}"/>
            <input type="hidden" name="action" value="delete-account"/>
            <input type="password" name="deletePassword" class="input-field mb-4" required placeholder="Enter your password"/>
            <div class="flex gap-3">
                <button type="button" onclick="document.getElementById('deleteModal').classList.add('hidden')"
                    class="flex-1 px-4 py-2.5 rounded-xl border border-slate-300 dark:border-slate-600 text-slate-700 dark:text-slate-300 font-bold text-sm">
                    Cancel
                </button>
                <button type="submit" class="flex-1 px-4 py-2.5 rounded-xl bg-red-600 hover:bg-red-700 text-white font-bold text-sm transition-all">
                    Delete Forever
                </button>
            </div>
        </form>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp">
    <jsp:param name="activeTab" value="profile"/>
</jsp:include>
<script>
// Dark mode toggle
document.getElementById('themeToggle').addEventListener('change', function(){
    var dark = this.checked;
    document.documentElement.classList.toggle('dark', dark);
    localStorage.setItem('vigha-dark', dark);
    fetch('${pageContext.request.contextPath}/user/settings', {
        method: 'POST',
        headers: {'Content-Type':'application/x-www-form-urlencoded','X-Requested-With':'XMLHttpRequest'},
        body: 'action=toggle-theme&theme=' + (dark ? 'dark' : 'light')
    });
});

// Password strength
function checkStrength(pw) {
    var score = 0;
    if (pw.length >= 8) score++;
    if (/[A-Z]/.test(pw)) score++;
    if (/\d/.test(pw)) score++;
    if (/[^A-Za-z0-9]/.test(pw)) score++;
    var colors = ['bg-red-500','bg-amber-500','bg-amber-400','bg-green-500'];
    var labels = ['Weak','Fair','Good','Strong'];
    for (var i = 1; i <= 4; i++) {
        var bar = document.getElementById('str'+i);
        bar.className = 'h-1 flex-1 rounded-full ' + (i <= score ? colors[score-1] : 'bg-slate-200 dark:bg-slate-700');
    }
    document.getElementById('strText').textContent = pw.length > 0 ? labels[Math.max(score-1,0)] : '';
    document.getElementById('strText').className = 'text-xs mt-1 ' + (score >= 3 ? 'text-green-600' : score >= 2 ? 'text-amber-600' : 'text-red-500');
}

// Confirm match
document.getElementById('pwForm').addEventListener('submit', function(e){
    var np = document.getElementById('newPw').value;
    var cp = document.getElementById('confirmPw').value;
    if (np !== cp) {
        e.preventDefault();
        document.getElementById('matchErr').classList.add('visible');
        document.getElementById('confirmPw').classList.add('field-error');
    }
});
</script>
</body>
</html>
