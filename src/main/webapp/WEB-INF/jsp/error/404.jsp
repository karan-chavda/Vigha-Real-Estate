<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Vigha - Page Not Found</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] min-h-screen flex items-center justify-center">
    <div class="text-center">
        <div class="w-20 h-20 bg-primary rounded-2xl flex items-center justify-center shadow-lg mx-auto mb-6">
            <span class="material-symbols-outlined text-white text-5xl">corporate_fare</span>
        </div>
        <h1 class="text-6xl font-bold text-slate-800 mb-2">404</h1>
        <p class="text-slate-500 mb-8">Page not found</p>
        <a href="${pageContext.request.contextPath}/" class="px-6 py-3 bg-primary text-white rounded-xl font-bold shadow-md hover:bg-primary-dark transition-all">Go Home</a>
    </div>
</body>
</html>
