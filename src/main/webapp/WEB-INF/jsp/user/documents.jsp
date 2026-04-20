<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - Documents</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-24">
<main class="container mx-auto px-4 py-6 max-w-3xl">
    <a href="${pageContext.request.contextPath}/user/my-properties" class="inline-flex items-center gap-1 text-sm text-primary font-semibold mb-4 hover:underline">
        <span class="material-symbols-outlined text-lg">arrow_back</span> My Properties
    </a>
    <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white mb-2">Document Manager</h1>
    <c:if test="${not empty property}"><p class="text-sm text-slate-500 mb-6">Property: <strong>${property.propertyName}</strong></p></c:if>

    <!-- Upload Form -->
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 p-6 mb-6 animate-fade-in">
        <h3 class="text-base font-extrabold text-slate-800 dark:text-white mb-4 flex items-center gap-2">
            <span class="material-symbols-outlined text-primary">upload_file</span> Upload Document
        </h3>
        <form action="${pageContext.request.contextPath}/user/documents/upload" method="post" enctype="multipart/form-data">
            <input type="hidden" name="_csrf" value="${_csrf}"/>
            <input type="hidden" name="propertyId" value="${propertyId}" />
            <div class="space-y-4">
                <div class="border-2 border-dashed border-slate-200 dark:border-slate-700 rounded-xl p-6 text-center hover:border-primary/50 transition-colors">
                    <span class="material-symbols-outlined text-slate-400 text-3xl mb-2">cloud_upload</span>
                    <p class="text-sm text-slate-600 dark:text-slate-400 mb-2">Choose a file (PDF, DOC, images - max 10MB)</p>
                    <input type="file" name="file" required class="text-sm text-slate-500 file:mr-3 file:py-2 file:px-4 file:rounded-lg file:border-0 file:text-sm file:font-bold file:bg-primary/10 file:text-primary hover:file:bg-primary/20" />
                </div>
                <div>
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1">Description</label>
                    <input name="description" class="input-field" placeholder="Brief description of the document" />
                </div>
                <div>
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-2">Access Level</label>
                    <div class="flex gap-3">
                        <label class="flex items-center gap-2 px-4 py-2 bg-slate-50 dark:bg-slate-800 rounded-xl border border-slate-200 dark:border-slate-700 cursor-pointer hover:border-primary/50 transition-colors">
                            <input type="radio" name="accessLevel" value="PUBLIC" class="text-primary" /> <span class="text-sm font-medium">Public</span>
                        </label>
                        <label class="flex items-center gap-2 px-4 py-2 bg-slate-50 dark:bg-slate-800 rounded-xl border border-slate-200 dark:border-slate-700 cursor-pointer hover:border-primary/50 transition-colors">
                            <input type="radio" name="accessLevel" value="PRIVATE" checked class="text-primary" /> <span class="text-sm font-medium">Private</span>
                        </label>
                        <label class="flex items-center gap-2 px-4 py-2 bg-slate-50 dark:bg-slate-800 rounded-xl border border-slate-200 dark:border-slate-700 cursor-pointer hover:border-primary/50 transition-colors">
                            <input type="radio" name="accessLevel" value="RESTRICTED" class="text-primary" onchange="document.getElementById('accessUsers').style.display=this.checked?'block':'none'" /> <span class="text-sm font-medium">Restricted</span>
                        </label>
                    </div>
                </div>
                <div id="accessUsers" style="display:none">
                    <label class="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-1">Grant Access To</label>
                    <div class="max-h-32 overflow-y-auto border border-slate-200 dark:border-slate-700 rounded-xl p-3 space-y-2">
                        <c:forEach var="u" items="${users}">
                            <c:if test="${u.userId != user.userId}">
                                <label class="flex items-center gap-2 text-sm">
                                    <input type="checkbox" name="grantUserId" value="${u.userId}" class="text-primary rounded" />
                                    ${u.firstName} ${u.lastName} (${u.email})
                                </label>
                            </c:if>
                        </c:forEach>
                    </div>
                </div>
                <button type="submit" class="btn-primary w-full justify-center">
                    <span class="material-symbols-outlined text-lg">upload</span> Upload Document
                </button>
            </div>
        </form>
    </div>

    <!-- Existing Documents -->
    <c:if test="${not empty documents}">
    <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden">
        <div class="px-6 py-4 border-b border-slate-100 dark:border-slate-800">
            <h3 class="text-base font-extrabold text-slate-800 dark:text-white flex items-center gap-2">
                <span class="material-symbols-outlined text-primary">folder</span> Uploaded Documents (${documents.size()})
            </h3>
        </div>
        <div class="divide-y divide-slate-100 dark:divide-slate-800">
            <c:forEach var="doc" items="${documents}">
                <div class="px-6 py-4 flex items-center gap-3">
                    <span class="material-symbols-outlined text-primary text-2xl">${doc.fileIcon}</span>
                    <div class="flex-1 min-w-0">
                        <p class="text-sm font-bold text-slate-700 dark:text-slate-200 truncate">${doc.fileName}</p>
                        <p class="text-xs text-slate-500">${doc.formattedSize} &bull; ${doc.accessLevel} &bull; <fmt:formatDate value="${doc.createdAt}" pattern="MMM dd, yyyy"/></p>
                    </div>
                    <div class="flex items-center gap-2">
                        <form method="post" action="${pageContext.request.contextPath}/user/documents/access" class="inline">
                            <input type="hidden" name="_csrf" value="${_csrf}"/>
                            <input type="hidden" name="documentId" value="${doc.documentId}"/>
                            <input type="hidden" name="propertyId" value="${propertyId}"/>
                            <input type="hidden" name="action" value="updateLevel"/>
                            <select name="level" onchange="this.form.submit()" class="text-xs bg-slate-50 dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg px-2 py-1">
                                <option value="PUBLIC" ${doc.accessLevel == 'PUBLIC' ? 'selected' : ''}>Public</option>
                                <option value="PRIVATE" ${doc.accessLevel == 'PRIVATE' ? 'selected' : ''}>Private</option>
                                <option value="RESTRICTED" ${doc.accessLevel == 'RESTRICTED' ? 'selected' : ''}>Restricted</option>
                            </select>
                        </form>
                        <a href="${pageContext.request.contextPath}/user/documents/download?id=${doc.documentId}" class="text-slate-400 hover:text-primary transition-colors" title="Download">
                            <span class="material-symbols-outlined text-[20px]">download</span>
                        </a>
                        <form method="post" action="${pageContext.request.contextPath}/user/documents/delete" class="inline" onsubmit="return confirm('Delete this document?')">
                            <input type="hidden" name="_csrf" value="${_csrf}"/>
                            <input type="hidden" name="documentId" value="${doc.documentId}"/>
                            <input type="hidden" name="propertyId" value="${propertyId}"/>
                            <button type="submit" class="text-slate-400 hover:text-red-500 transition-colors" title="Delete">
                                <span class="material-symbols-outlined text-[20px]">delete</span>
                            </button>
                        </form>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
    </c:if>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="profile"/></jsp:include>
</body></html>
