<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Real Estate - Select Language</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<div class="bg-background-light dark:bg-background-dark min-h-screen flex items-center justify-center p-4">
    <div class="max-w-md w-full">
        <div class="flex flex-col items-center mb-10">
            <div class="w-20 h-20 bg-primary rounded-2xl flex items-center justify-center shadow-lg shadow-primary/20 mb-6">
                <span class="material-symbols-outlined text-white text-5xl">corporate_fare</span>
            </div>
            <h1 class="text-3xl font-bold text-slate-900 dark:text-white mb-1 tracking-tight uppercase">VIGHA</h1>
            <p class="text-slate-500 dark:text-slate-400 text-sm font-medium">Your Trusted Property Partner</p>
        </div>
        <form action="${pageContext.request.contextPath}/language" method="post">
        <div class="bg-white dark:bg-slate-800 p-8 rounded-[24px] shadow-xl border border-slate-100 dark:border-slate-700">
            <div class="flex items-center justify-center gap-2 mb-8 text-primary font-semibold">
                <span class="material-symbols-outlined text-xl">language</span>
                <span class="text-lg">Select Language</span>
            </div>
            <div class="space-y-4 mb-8">
                <label class="group cursor-pointer flex items-center justify-between p-4 rounded-xl border-2 transition-all hover:shadow-md border-primary bg-teal-50 dark:bg-teal-900/10" onclick="selectLang(this,'en')">
                    <div class="flex flex-col">
                        <span class="font-bold text-slate-900 dark:text-white">English</span>
                        <span class="text-xs text-slate-500 dark:text-slate-400 uppercase tracking-wider">EN</span>
                    </div>
                    <div class="w-6 h-6 rounded-full border-2 border-primary flex items-center justify-center">
                        <div class="w-3 h-3 bg-primary rounded-full lang-dot"></div>
                    </div>
                </label>
                <label class="group cursor-pointer flex items-center justify-between p-4 rounded-xl border-2 transition-all hover:shadow-md border-slate-200 dark:border-slate-700" onclick="selectLang(this,'hi')">
                    <div class="flex flex-col">
                        <span class="font-bold text-slate-900 dark:text-white">हिंदी</span>
                        <span class="text-xs text-slate-500 dark:text-slate-400 uppercase tracking-wider">HI</span>
                    </div>
                    <div class="w-6 h-6 rounded-full border-2 border-slate-300 dark:border-slate-600 flex items-center justify-center">
                        <div class="w-3 h-3 bg-primary rounded-full lang-dot hidden"></div>
                    </div>
                </label>
                <label class="group cursor-pointer flex items-center justify-between p-4 rounded-xl border-2 transition-all hover:shadow-md border-slate-200 dark:border-slate-700" onclick="selectLang(this,'gu')">
                    <div class="flex flex-col">
                        <span class="font-bold text-slate-900 dark:text-white">ગુજરાતી</span>
                        <span class="text-xs text-slate-500 dark:text-slate-400 uppercase tracking-wider">GU</span>
                    </div>
                    <div class="w-6 h-6 rounded-full border-2 border-slate-300 dark:border-slate-600 flex items-center justify-center">
                        <div class="w-3 h-3 bg-primary rounded-full lang-dot hidden"></div>
                    </div>
                </label>
            </div>
            <input type="hidden" name="language" id="langInput" value="en"/>
            <button type="submit" class="w-full py-4 bg-primary hover:bg-primary-dark text-white font-bold rounded-xl shadow-lg shadow-primary/30 active:scale-[0.98] transition-all flex items-center justify-center gap-2 group">
                Continue
                <span class="material-symbols-outlined group-hover:translate-x-1 transition-transform">arrow_forward</span>
            </button>
        </div>
        </form>
        <p class="mt-8 text-center text-slate-400 dark:text-slate-500 text-xs">Student Engineering Project &bull; &copy; 2024 Vigha</p>
    </div>
</div>
<script>
function selectLang(el, lang) {
    document.getElementById('langInput').value = lang;
    document.querySelectorAll('.space-y-4 > label').forEach(function(l) {
        l.classList.remove('border-primary','bg-teal-50','dark:bg-teal-900/10');
        l.classList.add('border-slate-200','dark:border-slate-700');
        var circle = l.querySelector('.w-6');
        circle.classList.remove('border-primary');
        circle.classList.add('border-slate-300','dark:border-slate-600');
        l.querySelector('.lang-dot').classList.add('hidden');
    });
    el.classList.remove('border-slate-200','dark:border-slate-700');
    el.classList.add('border-primary','bg-teal-50','dark:bg-teal-900/10');
    var c = el.querySelector('.w-6');
    c.classList.remove('border-slate-300','dark:border-slate-600');
    c.classList.add('border-primary');
    el.querySelector('.lang-dot').classList.remove('hidden');
}
</script>
</body>
</html>
