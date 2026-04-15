<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="user" value="${sessionScope.loggedInUser}" />
<!DOCTYPE html>
<html lang="en"><head><title>Vigha - Chat</title><jsp:include page="/WEB-INF/jsp/common/head.jsp"/></head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<div class="pb-20">
<main class="container mx-auto max-w-5xl h-[calc(100vh-8rem)]">
    <div class="flex h-full bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden mx-4 my-4">
        <!-- Conversation List -->
        <div id="convList" class="w-full md:w-80 border-r border-slate-100 dark:border-slate-700 flex flex-col ${not empty activeConvId ? 'hidden md:flex' : ''}">
            <div class="px-4 py-4 border-b border-slate-100 dark:border-slate-800">
                <h2 class="text-lg font-extrabold text-slate-800 dark:text-white flex items-center gap-2">
                    <span class="material-symbols-outlined text-primary filled">chat</span> Messages
                </h2>
            </div>
            <div class="flex-1 overflow-y-auto custom-scrollbar">
                <c:choose>
                    <c:when test="${not empty conversations}">
                        <c:forEach var="conv" items="${conversations}">
                            <a href="${pageContext.request.contextPath}/user/chat/thread?with=${conv.otherUserId}"
                               class="flex items-center gap-3 px-4 py-3 hover:bg-slate-50 dark:hover:bg-slate-800 transition-colors border-b border-slate-50 dark:border-slate-800 ${conv.conversationId == activeConvId ? 'bg-primary/5 border-l-2 border-l-primary' : ''}">
                                <div class="w-10 h-10 bg-gradient-to-br from-primary to-primary-light rounded-full flex items-center justify-center text-white font-bold text-sm flex-shrink-0">
                                    ${conv.otherUserInitials}
                                </div>
                                <div class="flex-1 min-w-0">
                                    <div class="flex items-center justify-between">
                                        <p class="font-bold text-sm text-slate-800 dark:text-white truncate">${conv.otherUserName}</p>
                                        <c:if test="${conv.lastMessageAt != null}">
                                            <span class="text-[10px] text-slate-400"><fmt:formatDate value="${conv.lastMessageAt}" pattern="hh:mm a"/></span>
                                        </c:if>
                                    </div>
                                    <div class="flex items-center justify-between mt-0.5">
                                        <p class="text-xs text-slate-500 truncate">${not empty conv.lastMessage ? conv.lastMessage : 'Start a conversation'}</p>
                                        <c:if test="${conv.unreadCount > 0}">
                                            <span class="min-w-[18px] h-[18px] bg-primary rounded-full text-[10px] font-bold text-white flex items-center justify-center px-1">${conv.unreadCount}</span>
                                        </c:if>
                                    </div>
                                </div>
                            </a>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="flex flex-col items-center justify-center h-64 text-center p-6">
                            <div class="w-16 h-16 bg-slate-100 dark:bg-slate-800 rounded-2xl flex items-center justify-center mb-3">
                                <span class="material-symbols-outlined text-slate-400 text-3xl">forum</span>
                            </div>
                            <p class="text-sm font-bold text-slate-700 dark:text-slate-300">No conversations yet</p>
                            <p class="text-xs text-slate-500 mt-1">Start chatting with property owners from the Browse page</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- Chat Thread -->
        <div id="chatThread" class="flex-1 flex flex-col ${empty activeConvId ? 'hidden md:flex' : ''}">
            <c:choose>
                <c:when test="${not empty activeConvId}">
                    <div class="px-4 py-3 border-b border-slate-100 dark:border-slate-800 flex items-center gap-3">
                        <button onclick="document.getElementById('convList').classList.remove('hidden');document.getElementById('chatThread').classList.add('hidden')" class="md:hidden text-slate-500 mr-1">
                            <span class="material-symbols-outlined">arrow_back</span>
                        </button>
                        <div class="w-9 h-9 bg-gradient-to-br from-primary to-primary-light rounded-full flex items-center justify-center text-white font-bold text-sm">
                            <c:forEach var="c" items="${conversations}"><c:if test="${c.conversationId == activeConvId}">${c.otherUserInitials}</c:if></c:forEach>
                        </div>
                        <div>
                            <p class="font-bold text-sm text-slate-800 dark:text-white">
                                <c:forEach var="c" items="${conversations}"><c:if test="${c.conversationId == activeConvId}">${c.otherUserName}</c:if></c:forEach>
                            </p>
                            <p class="text-[11px] text-slate-500">Online</p>
                        </div>
                    </div>
                    <div id="msgContainer" class="flex-1 overflow-y-auto custom-scrollbar px-4 py-4 space-y-3" style="scroll-behavior:smooth">
                        <c:forEach var="msg" items="${messages}">
                            <div class="flex ${msg.senderId == user.userId ? 'justify-end' : 'justify-start'}">
                                <div class="${msg.senderId == user.userId ? 'bg-primary text-white rounded-2xl rounded-br-md' : 'bg-slate-100 dark:bg-slate-800 text-slate-800 dark:text-slate-200 rounded-2xl rounded-bl-md'} px-4 py-2.5 max-w-[75%] shadow-sm">
                                    <p class="text-sm">${msg.content}</p>
                                    <p class="${msg.senderId == user.userId ? 'text-white/60' : 'text-slate-400'} text-[10px] mt-1 text-right">
                                        <fmt:formatDate value="${msg.createdAt}" pattern="hh:mm a"/>
                                    </p>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                    <form id="chatForm" class="px-4 py-3 border-t border-slate-100 dark:border-slate-800 flex items-center gap-2" onsubmit="return sendMsg()">
                        <input type="hidden" id="convIdInput" value="${activeConvId}" />
                        <input id="msgInput" class="input-field flex-1" placeholder="Type a message..." autocomplete="off" />
                        <button type="submit" class="w-10 h-10 bg-primary hover:bg-primary-dark text-white rounded-xl flex items-center justify-center transition-all hover:shadow-lg">
                            <span class="material-symbols-outlined text-lg">send</span>
                        </button>
                    </form>
                    <script>
                    var msgC = document.getElementById('msgContainer');
                    if(msgC) msgC.scrollTop = msgC.scrollHeight;
                    function sendMsg(){
                        var input = document.getElementById('msgInput');
                        var content = input.value.trim();
                        if(!content) return false;
                        var convId = document.getElementById('convIdInput').value;
                        var fd = new FormData();
                        fd.append('conversationId', convId);
                        fd.append('content', content);
                        fetch('${pageContext.request.contextPath}/user/chat/send', {method:'POST', body: new URLSearchParams(fd)})
                        .then(function(r){return r.json()})
                        .then(function(d){
                            if(d.success){
                                var div = document.createElement('div');
                                div.className = 'flex justify-end';
                                div.innerHTML = '<div class="bg-primary text-white rounded-2xl rounded-br-md px-4 py-2.5 max-w-[75%] shadow-sm"><p class="text-sm">'+content+'</p><p class="text-white/60 text-[10px] mt-1 text-right">Just now</p></div>';
                                msgC.appendChild(div);
                                msgC.scrollTop = msgC.scrollHeight;
                                input.value = '';
                            }
                        });
                        return false;
                    }
                    // Auto-refresh messages every 5s
                    setInterval(function(){
                        var convId = document.getElementById('convIdInput').value;
                        fetch('${pageContext.request.contextPath}/user/chat/messages?convId='+convId+'&offset=0')
                        .then(function(r){return r.json()})
                        .then(function(msgs){
                            var existing = msgC.children.length;
                            if(msgs.length > existing) location.reload();
                        }).catch(function(){});
                    }, 5000);
                    </script>
                </c:when>
                <c:otherwise>
                    <div class="flex-1 flex flex-col items-center justify-center text-center p-8">
                        <div class="w-20 h-20 bg-slate-100 dark:bg-slate-800 rounded-3xl flex items-center justify-center mb-4">
                            <span class="material-symbols-outlined text-slate-300 dark:text-slate-600 text-5xl">chat_bubble</span>
                        </div>
                        <h3 class="text-lg font-bold text-slate-700 dark:text-slate-300">Select a conversation</h3>
                        <p class="text-sm text-slate-500 mt-1 max-w-xs">Choose a conversation from the list or start a new one by contacting a property owner</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</main>
</div>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp"><jsp:param name="activeTab" value="chat"/></jsp:include>
</body></html>
