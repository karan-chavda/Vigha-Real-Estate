<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Real Estate - Sign In</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<div class="min-h-screen flex items-center justify-center p-4">
    <div class="max-w-[460px] w-full my-8">
        <div class="flex flex-col items-center mb-8 animate-fade-in">
            <div class="w-16 h-16 bg-gradient-to-br from-primary to-primary-light rounded-2xl flex items-center justify-center shadow-xl shadow-primary/20 mb-4">
                <span class="material-symbols-outlined text-white text-4xl">corporate_fare</span>
            </div>
            <h1 class="text-2xl font-extrabold text-slate-900 dark:text-white tracking-tight uppercase">VIGHA</h1>
            <p class="text-slate-500 dark:text-slate-400 text-sm font-medium">Your Trusted Property Partner</p>
        </div>
        <c:if test="${not empty error}">
            <div class="mb-4 p-3 bg-red-50 dark:bg-red-900/20 border border-red-200 dark:border-red-800 rounded-xl text-red-600 dark:text-red-400 text-sm font-medium text-center animate-slide-up flex items-center justify-center gap-2">
                <span class="material-symbols-outlined text-lg">error</span>${error}
            </div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="mb-4 p-3 bg-emerald-50 dark:bg-emerald-900/20 border border-emerald-200 dark:border-emerald-800 rounded-xl text-emerald-600 dark:text-emerald-400 text-sm font-medium text-center animate-slide-up flex items-center justify-center gap-2">
                <span class="material-symbols-outlined text-lg">check_circle</span>${success}
            </div>
        </c:if>
        <div class="bg-white dark:bg-surface-dark p-8 rounded-[24px] shadow-xl border border-slate-100 dark:border-slate-700 relative overflow-hidden animate-slide-up">
            <div class="absolute top-0 left-0 w-full h-1 bg-gradient-to-r from-primary-light via-primary to-teal-800"></div>

            <!-- Login Form -->
            <div id="loginForm" style="${isLogin == false ? 'display:none' : ''}">
                <div class="mb-6 text-center">
                    <h2 class="text-xl font-extrabold text-slate-800 dark:text-white mb-1">Welcome Back</h2>
                    <p class="text-slate-500 dark:text-slate-400 text-sm">Sign in to your account</p>
                </div>
                <form action="${pageContext.request.contextPath}/auth" method="post" id="loginFormEl" novalidate>
                    <input type="hidden" name="action" value="login"/>
                    <input type="hidden" name="_csrf" value="${_csrf}"/>
                    <div class="space-y-4">
                        <div>
                            <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Email</label>
                            <div class="relative">
                                <span class="absolute inset-y-0 left-0 pl-3 flex items-center"><span class="material-symbols-outlined text-slate-400 text-[20px]">mail</span></span>
                                <input id="loginEmail" name="email" class="input-field pl-10" placeholder="you@example.com" type="email" required/>
                            </div>
                            <span class="error-text" id="loginEmailErr"></span>
                        </div>
                        <div>
                            <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1.5">Password</label>
                            <div class="relative">
                                <span class="absolute inset-y-0 left-0 pl-3 flex items-center"><span class="material-symbols-outlined text-slate-400 text-[20px]">lock</span></span>
                                <input id="loginPwd" name="password" class="input-field pl-10 pr-11" placeholder="••••••••" type="password" required/>
                                <button type="button" class="absolute inset-y-0 right-0 pr-3 flex items-center" onclick="togglePwd('loginPwd', this)">
                                    <span class="material-symbols-outlined text-slate-400 text-[20px] hover:text-primary transition-colors">visibility</span>
                                </button>
                            </div>
                            <span class="error-text" id="loginPwdErr"></span>
                        </div>
                        <div class="flex items-center justify-between">
                            <label class="flex items-center gap-2 text-sm text-slate-600 dark:text-slate-400 cursor-pointer">
                                <input type="checkbox" name="rememberMe" class="w-4 h-4 rounded text-primary border-slate-300"/>
                                <span>Remember me</span>
                            </label>
                        </div>
                        <button type="submit" id="loginBtn" class="btn-primary w-full justify-center py-3.5 text-base relative overflow-hidden">
                            <span class="btn-text">Sign In</span>
                            <span class="material-symbols-outlined text-[20px] btn-text">login</span>
                            <span class="btn-loader hidden absolute inset-0 flex items-center justify-center">
                                <span class="w-5 h-5 border-2 border-white/30 border-t-white rounded-full animate-spin"></span>
                            </span>
                        </button>
                        <div class="text-center pt-1">
                            <span class="text-slate-500 text-sm">Don't have an account? </span>
                            <button type="button" class="text-primary font-bold text-sm hover:underline" onclick="toggleAuth()">Sign up</button>
                        </div>
                    </div>
                </form>
            </div>

            <!-- Register Form -->
            <div id="registerForm" style="${isLogin == false ? '' : 'display:none'}">
                <div class="mb-6 text-center">
                    <h2 class="text-xl font-extrabold text-slate-800 dark:text-white mb-1">Create Account</h2>
                    <p class="text-slate-500 dark:text-slate-400 text-sm">Start your real estate journey</p>
                </div>
                <form action="${pageContext.request.contextPath}/auth" method="post" id="regFormEl" novalidate>
                    <input type="hidden" name="action" value="register"/>
                    <input type="hidden" name="_csrf" value="${_csrf}"/>
                    <div class="space-y-3">
                        <div class="grid grid-cols-2 gap-3">
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 mb-1 uppercase tracking-wider">First Name*</label>
                                <input id="regFN" name="firstName" class="input-field" placeholder="First Name" required/>
                                <span class="error-text" id="regFNErr"></span>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 mb-1 uppercase tracking-wider">Last Name*</label>
                                <input id="regLN" name="lastName" class="input-field" placeholder="Last Name" required/>
                                <span class="error-text" id="regLNErr"></span>
                            </div>
                        </div>
                        <div>
                            <label class="block text-[11px] font-bold text-slate-500 mb-1 uppercase tracking-wider">Email*</label>
                            <div class="relative">
                                <span class="absolute inset-y-0 left-0 pl-3 flex items-center"><span class="material-symbols-outlined text-slate-400 text-[20px]">mail</span></span>
                                <input id="regEmail" name="email" class="input-field pl-10" placeholder="you@example.com" type="email" required/>
                            </div>
                            <span class="error-text" id="regEmailErr"></span>
                        </div>
                        <div>
                            <label class="block text-[11px] font-bold text-slate-500 mb-1 uppercase tracking-wider">Mobile</label>
                            <div class="relative">
                                <span class="absolute inset-y-0 left-0 pl-3 flex items-center"><span class="material-symbols-outlined text-slate-400 text-[20px]">phone</span></span>
                                <input id="regMobile" name="mobile" class="input-field pl-10" placeholder="10-digit mobile" maxlength="10"/>
                            </div>
                            <span class="error-text" id="regMobileErr"></span>
                        </div>
                        <div>
                            <label class="block text-[11px] font-bold text-slate-500 mb-1 uppercase tracking-wider">Password*</label>
                            <div class="relative">
                                <span class="absolute inset-y-0 left-0 pl-3 flex items-center"><span class="material-symbols-outlined text-slate-400 text-[20px]">lock</span></span>
                                <input id="regPwd" name="password" class="input-field pl-10 pr-11" placeholder="8+ chars, 1 uppercase, 1 number" type="password" required/>
                                <button type="button" class="absolute inset-y-0 right-0 pr-3 flex items-center" onclick="togglePwd('regPwd', this)">
                                    <span class="material-symbols-outlined text-slate-400 text-[20px] hover:text-primary transition-colors">visibility</span>
                                </button>
                            </div>
                            <span class="error-text" id="regPwdErr"></span>
                            <div id="pwdStrength" class="mt-2 hidden">
                                <div class="flex items-center justify-between mb-1">
                                    <span class="text-[10px] font-bold text-slate-500 uppercase">Password Strength</span>
                                    <span id="pwdLabel" class="text-[10px] font-bold">Weak</span>
                                </div>
                                <div class="h-1.5 rounded-full bg-slate-200 overflow-hidden">
                                    <div id="pwdBar" class="h-full rounded-full transition-all duration-300" style="width:0%"></div>
                                </div>
                            </div>
                        </div>
                        <div>
                            <label class="block text-[11px] font-bold text-slate-500 mb-1 uppercase tracking-wider">Confirm Password*</label>
                            <div class="relative">
                                <span class="absolute inset-y-0 left-0 pl-3 flex items-center"><span class="material-symbols-outlined text-slate-400 text-[20px]">lock</span></span>
                                <input id="regConfirmPwd" class="input-field pl-10 pr-11" placeholder="Repeat password" type="password" required/>
                                <button type="button" class="absolute inset-y-0 right-0 pr-3 flex items-center" onclick="togglePwd('regConfirmPwd', this)">
                                    <span class="material-symbols-outlined text-slate-400 text-[20px] hover:text-primary transition-colors">visibility</span>
                                </button>
                            </div>
                            <span class="error-text" id="regConfirmErr"></span>
                        </div>
                        <div class="p-3 bg-slate-50 dark:bg-slate-800/50 rounded-xl border border-slate-100 dark:border-slate-700">
                            <label class="flex items-center cursor-pointer">
                                <input name="isBroker" class="w-4 h-4 rounded text-primary" type="checkbox" onchange="document.getElementById('agencyDiv').style.display=this.checked?'block':'none'"/>
                                <span class="ml-2 text-sm font-medium text-slate-700 dark:text-slate-300">I am a Real Estate Broker</span>
                            </label>
                            <div id="agencyDiv" class="mt-2" style="display:none">
                                <input name="agencyName" class="input-field text-sm" placeholder="Agency Name"/>
                            </div>
                        </div>
                        <button type="submit" id="regBtn" class="btn-primary w-full justify-center py-3.5 text-base mt-2 relative overflow-hidden">
                            <span class="btn-text">Create Account</span>
                            <span class="material-symbols-outlined text-[20px] btn-text">person_add</span>
                            <span class="btn-loader hidden absolute inset-0 flex items-center justify-center">
                                <span class="w-5 h-5 border-2 border-white/30 border-t-white rounded-full animate-spin"></span>
                            </span>
                        </button>
                        <div class="text-center pt-1">
                            <span class="text-slate-500 text-sm">Already have an account? </span>
                            <button type="button" class="text-primary font-bold text-sm hover:underline" onclick="toggleAuth()">Sign in</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
        <p class="mt-8 text-center text-slate-400 text-xs">&copy; 2024 Vigha Real Estate Platform. All rights reserved.</p>
    </div>
</div>
<script>
// Toggle password visibility
function togglePwd(inputId, btn) {
    var input = document.getElementById(inputId);
    var icon = btn.querySelector('.material-symbols-outlined');
    if (input.type === 'password') {
        input.type = 'text';
        icon.textContent = 'visibility_off';
        icon.classList.add('text-primary');
        icon.classList.remove('text-slate-400');
    } else {
        input.type = 'password';
        icon.textContent = 'visibility';
        icon.classList.remove('text-primary');
        icon.classList.add('text-slate-400');
    }
}

// Toggle auth forms
function toggleAuth() {
    var l = document.getElementById('loginForm'), r = document.getElementById('registerForm');
    if (l.style.display === 'none') { l.style.display=''; r.style.display='none'; }
    else { l.style.display='none'; r.style.display=''; }
}

// Show error under field
function setError(id, msg) {
    var el = document.getElementById(id);
    el.textContent = msg;
    el.classList.add('visible');
    var inp = el.previousElementSibling;
    if (inp && inp.classList) {
        var field = inp.querySelector('input') || inp;
        if (field.classList) field.classList.add('field-error');
    }
}
function clearError(id) {
    var el = document.getElementById(id);
    el.classList.remove('visible');
    el.textContent = '';
    var inp = el.previousElementSibling;
    if (inp && inp.classList) {
        var field = inp.querySelector('input') || inp;
        if (field.classList) { field.classList.remove('field-error'); field.classList.add('field-success'); }
    }
}

// Show loading spinner on button
function showBtnLoading(btn) {
    btn.disabled = true;
    btn.querySelectorAll('.btn-text').forEach(function(e) { e.classList.add('invisible'); });
    btn.querySelector('.btn-loader').classList.remove('hidden');
}

// Login validation
document.getElementById('loginFormEl').addEventListener('submit', function(e) {
    var ok = true;
    var email = document.getElementById('loginEmail');
    if (!validateEmail(email.value)) { setError('loginEmailErr', 'Please enter a valid email address'); ok = false; } else clearError('loginEmailErr');
    var pwd = document.getElementById('loginPwd');
    if (!pwd.value.trim()) { setError('loginPwdErr', 'Enter your password'); ok = false; } else clearError('loginPwdErr');
    if (!ok) { e.preventDefault(); return; }
    showBtnLoading(document.getElementById('loginBtn'));
});

// Register validation
document.getElementById('regFormEl').addEventListener('submit', function(e) {
    var ok = true;
    var fn = document.getElementById('regFN');
    if (!fn.value.trim()) { setError('regFNErr', 'First name is required'); ok = false; } else clearError('regFNErr');
    var ln = document.getElementById('regLN');
    if (!ln.value.trim()) { setError('regLNErr', 'Last name is required'); ok = false; } else clearError('regLNErr');
    var em = document.getElementById('regEmail');
    if (!validateEmail(em.value)) { setError('regEmailErr', 'Please enter a valid email address'); ok = false; } else clearError('regEmailErr');
    var m = document.getElementById('regMobile');
    if (m.value && !validateMobile(m.value)) { setError('regMobileErr', 'Mobile must be exactly 10 digits'); ok = false; } else clearError('regMobileErr');
    var p = document.getElementById('regPwd');
    if (!validatePassword(p.value)) { setError('regPwdErr', 'Min 8 chars, 1 uppercase, 1 number required'); ok = false; } else clearError('regPwdErr');
    var cp = document.getElementById('regConfirmPwd');
    if (cp.value !== p.value) { setError('regConfirmErr', 'Passwords do not match'); ok = false; } else clearError('regConfirmErr');
    if (!ok) { e.preventDefault(); return; }
    showBtnLoading(document.getElementById('regBtn'));
});

// Real-time field validation on blur
['loginEmail','regEmail'].forEach(function(id) {
    var el = document.getElementById(id);
    if (el) el.addEventListener('blur', function() {
        if (this.value && !validateEmail(this.value)) setError(id+'Err', 'Invalid email format');
        else if (this.value) clearError(id+'Err');
    });
});
['regMobile'].forEach(function(id) {
    var el = document.getElementById(id);
    if (el) el.addEventListener('blur', function() {
        if (this.value && !validateMobile(this.value)) setError(id+'Err', 'Must be 10 digits');
        else if (this.value) clearError(id+'Err');
    });
});

// Password strength meter
document.getElementById('regPwd').addEventListener('input', function(){
    var s = document.getElementById('pwdStrength'), b = document.getElementById('pwdBar'), lb = document.getElementById('pwdLabel');
    var v = this.value;
    if (v) { s.classList.remove('hidden'); } else { s.classList.add('hidden'); return; }
    var score = 0;
    if (v.length >= 6) score += 20;
    if (v.length >= 8) score += 15;
    if (v.length >= 12) score += 10;
    if (/[A-Z]/.test(v)) score += 15;
    if (/[a-z]/.test(v)) score += 10;
    if (/[0-9]/.test(v)) score += 15;
    if (/[^A-Za-z0-9]/.test(v)) score += 15;
    b.style.width = score + '%';
    if (score < 30) { b.style.background = '#ef4444'; lb.textContent = 'Very Weak'; lb.style.color = '#ef4444'; }
    else if (score < 50) { b.style.background = '#f97316'; lb.textContent = 'Weak'; lb.style.color = '#f97316'; }
    else if (score < 70) { b.style.background = '#f59e0b'; lb.textContent = 'Fair'; lb.style.color = '#f59e0b'; }
    else if (score < 85) { b.style.background = '#22c55e'; lb.textContent = 'Strong'; lb.style.color = '#22c55e'; }
    else { b.style.background = '#10b981'; lb.textContent = 'Very Strong'; lb.style.color = '#10b981'; }
});

// Confirm password real-time check
document.getElementById('regConfirmPwd').addEventListener('input', function(){
    var pwd = document.getElementById('regPwd').value;
    if (this.value && this.value !== pwd) { setError('regConfirmErr', 'Passwords do not match'); }
    else if (this.value) { clearError('regConfirmErr'); }
});
</script>
</body></html>
