<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha — Review & Submit</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4 pb-24">
    <div class="w-full max-w-[800px] animate-fade-in">
        <div class="flex items-center gap-2 mb-8">
            <c:forEach var="i" begin="1" end="5">
                <div class="flex-1 h-1.5 rounded-full bg-primary"></div>
            </c:forEach>
        </div>

        <div class="bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden">
            <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800">
                <p class="text-xs font-bold text-primary uppercase tracking-wider mb-1">Step 5 of 5</p>
                <h1 class="text-2xl font-extrabold text-slate-800 dark:text-white">Review & Publish</h1>
                <p class="text-sm text-slate-500 mt-1">Upload photos and confirm your listing details</p>
            </div>

            <form action="${pageContext.request.contextPath}/user/sell/step5" method="post" enctype="multipart/form-data" id="step5Form">
            <input type="hidden" name="_csrf" value="${_csrf}"/>
            <div class="p-8 space-y-6">

                <!-- Listing Summary Card -->
                <div class="bg-gradient-to-br from-slate-50 to-primary/5 dark:from-slate-800 dark:to-primary/10 rounded-2xl border border-slate-200 dark:border-slate-700 p-6">
                    <h3 class="text-lg font-extrabold text-slate-800 dark:text-white mb-4 flex items-center gap-2">
                        <span class="material-symbols-outlined text-primary filled">summarize</span> Listing Summary
                    </h3>
                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                        <div>
                            <p class="text-xs text-slate-500 uppercase font-bold">Title</p>
                            <p class="text-sm font-bold text-slate-800 dark:text-white mt-0.5">${preview.propertyName}</p>
                        </div>
                        <div>
                            <p class="text-xs text-slate-500 uppercase font-bold">Type</p>
                            <p class="text-sm font-bold text-slate-800 dark:text-white mt-0.5">${preview.landTypeName}</p>
                        </div>
                        <div>
                            <p class="text-xs text-slate-500 uppercase font-bold">Location</p>
                            <p class="text-sm font-bold text-slate-800 dark:text-white mt-0.5">${preview.locationDisplay}</p>
                        </div>
                        <div>
                            <p class="text-xs text-slate-500 uppercase font-bold">Price</p>
                            <p class="text-sm font-bold text-primary mt-0.5">${preview.formattedPrice}
                                <c:if test="${preview.negotiable}">
                                    <span class="text-xs text-slate-400 font-normal"> (Negotiable)</span>
                                </c:if>
                            </p>
                        </div>
                        <c:if test="${not empty preview.addressLine}">
                        <div class="sm:col-span-2">
                            <p class="text-xs text-slate-500 uppercase font-bold">Address</p>
                            <p class="text-sm text-slate-700 dark:text-slate-300 mt-0.5">${preview.addressLine}</p>
                        </div>
                        </c:if>
                        <c:if test="${not empty preview.description}">
                        <div class="sm:col-span-2">
                            <p class="text-xs text-slate-500 uppercase font-bold">Description</p>
                            <p class="text-sm text-slate-700 dark:text-slate-300 mt-0.5 line-clamp-3">${preview.description}</p>
                        </div>
                        </c:if>
                    </div>
                    <c:if test="${not empty previewFeatures}">
                    <div class="mt-4 pt-4 border-t border-slate-200 dark:border-slate-700">
                        <p class="text-xs text-slate-500 uppercase font-bold mb-2">Features</p>
                        <div class="flex flex-wrap gap-2">
                            <c:forEach var="fn" items="${previewFeatures}">
                                <span class="px-2.5 py-1 bg-primary/10 text-primary text-xs font-bold rounded-lg">${fn}</span>
                            </c:forEach>
                        </div>
                    </div>
                    </c:if>
                    <div class="mt-4 pt-3 border-t border-slate-200 dark:border-slate-700 flex items-center gap-2">
                        <span class="material-symbols-outlined text-amber-500 text-[16px]">info</span>
                        <p class="text-xs text-slate-500">Something wrong? Use the <strong>Back</strong> button to edit previous steps.</p>
                    </div>
                </div>

                <!-- Photo Upload -->
                <section>
                    <h3 class="text-base font-extrabold mb-4 flex items-center gap-2 text-slate-800 dark:text-white">
                        <span class="material-symbols-outlined text-primary filled">add_photo_alternate</span> Property Photos
                    </h3>
                    <div id="dropZone" class="border-2 border-dashed border-slate-300 dark:border-slate-600 rounded-2xl p-8 text-center hover:border-primary/50 hover:bg-primary/5 transition-all cursor-pointer relative">
                        <input type="file" name="propertyImages" id="imageInput" multiple accept="image/*" class="absolute inset-0 opacity-0 cursor-pointer"/>
                        <span class="material-symbols-outlined text-4xl text-slate-400 mb-2">cloud_upload</span>
                        <p class="font-bold text-slate-700 dark:text-slate-300 mt-2">Drag & drop or click to upload</p>
                        <p class="text-xs text-slate-500 mt-1">JPG, PNG, WebP — max 10MB each — up to 10 images</p>
                    </div>
                    <div id="previewGrid" class="grid grid-cols-3 md:grid-cols-5 gap-3 mt-4 hidden"></div>
                    <p id="imageCount" class="text-xs text-slate-500 mt-2 hidden"><span id="imgCountNum">0</span> image(s) selected</p>
                </section>

                <!-- Approval Notice -->
                <div class="flex items-start gap-3 p-4 bg-amber-50 dark:bg-amber-500/10 rounded-xl border border-amber-200 dark:border-amber-500/20">
                    <span class="material-symbols-outlined text-amber-600 shrink-0">verified_user</span>
                    <div>
                        <p class="text-sm font-bold text-amber-800 dark:text-amber-300">Listing Review</p>
                        <p class="text-xs text-amber-700 dark:text-amber-400 mt-0.5">Your property will be reviewed by our team before it appears in search results. This usually takes under 24 hours.</p>
                    </div>
                </div>
            </div>

            <div class="bg-slate-50 dark:bg-slate-800/50 px-8 py-5 flex justify-between items-center border-t border-slate-100 dark:border-slate-800">
                <a href="${pageContext.request.contextPath}/user/sell/step4" class="px-6 py-2.5 rounded-xl border border-slate-300 dark:border-slate-600 text-slate-700 dark:text-slate-300 font-bold hover:bg-slate-100 dark:hover:bg-slate-800 flex items-center gap-2 text-sm transition-all">
                    <span class="material-symbols-outlined text-[18px]">arrow_back</span> Back
                </a>
                <button type="submit" id="submitBtn" class="px-8 py-3 rounded-xl bg-gradient-to-r from-primary to-primary-dark hover:from-primary-dark hover:to-primary text-white font-bold shadow-lg hover:shadow-xl flex items-center gap-2 text-sm transition-all relative overflow-hidden">
                    <span class="btn-text flex items-center gap-2"><span class="material-symbols-outlined text-[18px]">publish</span> Submit Listing</span>
                    <span class="btn-loader hidden absolute inset-0 flex items-center justify-center">
                        <span class="w-5 h-5 border-2 border-white/30 border-t-white rounded-full animate-spin"></span>
                    </span>
                </button>
            </div>
            </form>
        </div>
    </div>
</main>
<jsp:include page="/WEB-INF/jsp/common/user-bottomnav.jsp">
    <jsp:param name="activeTab" value="dashboard"/>
</jsp:include>
<script>
var imageInput = document.getElementById('imageInput');
var previewGrid = document.getElementById('previewGrid');
var imgCount = document.getElementById('imageCount');
var imgCountNum = document.getElementById('imgCountNum');
var dropZone = document.getElementById('dropZone');

dropZone.addEventListener('dragover', function(e) { e.preventDefault(); this.classList.add('border-primary','bg-primary/5'); });
dropZone.addEventListener('dragleave', function() { this.classList.remove('border-primary','bg-primary/5'); });
dropZone.addEventListener('drop', function(e) { e.preventDefault(); this.classList.remove('border-primary','bg-primary/5');
    imageInput.files = e.dataTransfer.files; updatePreview();
});
imageInput.addEventListener('change', updatePreview);

function updatePreview() {
    var files = imageInput.files;
    previewGrid.innerHTML = '';
    if (files.length > 0) {
        previewGrid.classList.remove('hidden');
        imgCount.classList.remove('hidden');
        imgCountNum.textContent = files.length;
        for (var i = 0; i < Math.min(files.length, 10); i++) {
            var reader = new FileReader();
            reader.onload = (function(idx) { return function(e) {
                var div = document.createElement('div');
                div.className = 'relative aspect-square rounded-xl overflow-hidden border border-slate-200 dark:border-slate-700 group';
                div.innerHTML = '<img src="'+e.target.result+'" class="w-full h-full object-cover"/>' +
                    (idx === 0 ? '<span class="absolute top-1 left-1 bg-primary text-white text-[8px] font-bold px-1.5 py-0.5 rounded-md">Cover</span>' : '') +
                    '<div class="absolute inset-0 bg-black/30 opacity-0 group-hover:opacity-100 transition-opacity flex items-center justify-center"><span class="material-symbols-outlined text-white text-xl">zoom_in</span></div>';
                previewGrid.appendChild(div);
            };})(i);
            reader.readAsDataURL(files[i]);
        }
        dropZone.querySelector('p.font-bold').textContent = files.length + ' image(s) ready';
    } else {
        previewGrid.classList.add('hidden');
        imgCount.classList.add('hidden');
        dropZone.querySelector('p.font-bold').textContent = 'Drag & drop or click to upload';
    }
}

document.getElementById('step5Form').addEventListener('submit', function(e) {
    var btn = document.getElementById('submitBtn');
    btn.disabled = true;
    btn.querySelector('.btn-text').classList.add('invisible');
    btn.querySelector('.btn-loader').classList.remove('hidden');
    var files = imageInput.files;
    for (var i = 0; i < files.length; i++) {
        if (files[i].size > 10 * 1024 * 1024) {
            e.preventDefault();
            btn.disabled = false;
            btn.querySelector('.btn-text').classList.remove('invisible');
            btn.querySelector('.btn-loader').classList.add('hidden');
            showToast('Image "' + files[i].name + '" exceeds 10MB limit', 'error');
            return;
        }
    }
});
</script>
</body>
</html>
