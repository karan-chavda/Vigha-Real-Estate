<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Vigha - Server Error</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-[#f3f4f6] min-h-screen flex items-center justify-center">
    <div class="text-center max-w-xl px-6">
        <div class="w-20 h-20 bg-red-500 rounded-2xl flex items-center justify-center shadow-lg mx-auto mb-6">
            <span class="material-symbols-outlined text-white text-5xl">error</span>
        </div>
        <h1 class="text-6xl font-bold text-slate-800 mb-2">500</h1>
        <p class="text-slate-500 mb-4">Something went wrong on the server.</p>
        <% if (exception != null) { %>
        <div class="bg-red-50 border border-red-200 rounded-xl px-4 py-3 text-left mb-6 text-xs font-mono text-red-700 overflow-x-auto">
            <strong><%= exception.getClass().getName() %>:</strong> <%= exception.getMessage() %>
            <% java.io.StringWriter sw = new java.io.StringWriter(); exception.printStackTrace(new java.io.PrintWriter(sw)); %>
            <pre class="mt-2 whitespace-pre-wrap"><%= sw.toString().substring(0, Math.min(sw.toString().length(), 1500)) %></pre>
        </div>
        <% } %>
        <a href="${pageContext.request.contextPath}/" class="px-6 py-3 bg-primary text-white rounded-xl font-bold shadow-md hover:bg-primary-dark transition-all">Go Home</a>
    </div>
</body>
</html>
