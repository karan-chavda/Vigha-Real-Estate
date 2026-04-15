<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="">
<head>
    <title>Vigha Real Estate - Sell Property Step 4</title>
    <jsp:include page="/WEB-INF/jsp/common/head.jsp"/>
</head>
<body class="bg-slate-50 dark:bg-background-dark text-slate-900 dark:text-slate-100 min-h-screen">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>
<main class="flex-grow flex items-start justify-center py-10 px-4 pb-24">
    <div class="w-full max-w-[800px] bg-white dark:bg-surface-dark rounded-2xl shadow-sm border border-slate-100 dark:border-slate-700 overflow-hidden animate-fade-in">
        <div class="px-8 py-6 border-b border-slate-100 dark:border-slate-800 flex items-center justify-between">
            <div>
                <h1 class="text-xl font-extrabold text-slate-800 dark:text-white">Step 4 of 4: Features & Photos</h1>
                <p class="text-sm text-slate-500 mt-0.5">Add photos and select features</p>
            </div>
            <div class="w-12 h-12 rounded-xl bg-gradient-to-br from-primary to-primary-light flex items-center justify-center text-white font-extrabold text-sm shadow-lg">4/4</div>
        </div>
        <form action="${pageContext.request.contextPath}/user/sell/step4" method="post" enctype="multipart/form-data" id="step4Form">
        <div class="p-8 space-y-8">
            <!-- Property Photos -->
            <section>
                <h3 class="text-lg font-extrabold mb-4 flex items-center gap-2 text-slate-800 dark:text-white">
                    <span class="material-symbols-outlined text-primary filled">add_photo_alternate</span> Property Photos
                </h3>
                <div id="dropZone" class="border-2 border-dashed border-slate-300 dark:border-slate-600 rounded-2xl p-8 text-center hover:border-primary/50 hover:bg-primary/5 transition-all cursor-pointer relative">
                    <input type="file" name="propertyImages" id="imageInput" multiple accept="image/*" class="absolute inset-0 opacity-0 cursor-pointer"/>
                    <span class="material-symbols-outlined text-4xl text-slate-400 mb-2">cloud_upload</span>
                    <p class="font-bold text-slate-700 dark:text-slate-300 mt-2">Drag & drop or click to upload</p>
                    <p class="text-xs text-slate-500 mt-1">JPG, PNG, WebP — max 10MB each — up to 10 images</p>
                </div>
                <!-- Image Previews -->
                <div id="previewGrid" class="grid grid-cols-3 md:grid-cols-5 gap-3 mt-4 hidden">
                </div>
                <p id="imageCount" class="text-xs text-slate-500 mt-2 hidden"><span id="imgCountNum">0</span> image(s) selected</p>
            </section>

            <!-- Features -->
            <section>
                <h3 class="text-lg font-extrabold mb-4 flex items-center gap-2 text-slate-800 dark:text-white">
                    <span class="material-symbols-outlined text-primary filled">stars</span> Features
                </h3>
                <div class="grid grid-cols-2 sm:grid-cols-3 gap-3">
                    <c:forEach var="f" items="${features}">
                        <label class="cursor-pointer group">
                            <input type="checkbox" name="featureId" value="${f.itemId}" class="sr-only peer"/>
                            <div class="p-3 border border-slate-200 dark:border-slate-700 rounded-xl text-xs font-bold text-center transition-all
                                        hover:border-primary/50 hover:bg-primary/5
                                        peer-checked:border-primary peer-checked:bg-primary/10 peer-checked:text-primary
                                        flex items-center justify-center gap-2">
                                <span class="material-symbols-outlined text-[16px] hidden peer-checked:inline text-primary filled">check_circle</span>
                                ${f.name}
                            </div>
                        </label>
                    </c:forEach>
                </div>
            </section>
        </div>
        <div class="bg-white dark:bg-surface-dark px-8 py-5 flex justify-between items-center border-t border-slate-100 dark:border-slate-800">
            <a href="${pageContext.request.contextPath}/user/sell/step3" class="px-6 py-2.5 rounded-xl border border-slate-300 dark:border-slate-600 text-slate-700 dark:text-slate-300 font-bold hover:bg-slate-50 dark:hover:bg-slate-800 flex items-center gap-2 text-sm transition-all">
                <span class="material-symbols-outlined text-[18px]">arrow_back</span> Back
            </a>
            <button type="submit" id="submitBtn" class="px-8 py-2.5 rounded-xl bg-primary hover:bg-primary-dark text-white font-bold shadow-md hover:shadow-xl flex items-center gap-2 text-sm transition-all relative overflow-hidden">
                <span class="btn-text flex items-center gap-2"><span class="material-symbols-outlined text-[18px]">check_circle</span> Submit Property</span>
                <span class="btn-loader hidden absolute inset-0 flex items-center justify-center">
                    <span class="w-5 h-5 border-2 border-white/30 border-t-white rounded-full animate-spin"></span>
                </span>
            </button>
        </div>
        </form>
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

// Drag and drop styles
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
                    (idx === 0 ? '<span class="absolute top-1 left-1 bg-primary text-white text-[8px] font-bold px-1.5 py-0.5 rounded-md">Primary</span>' : '') +
                    '<div class="absolute inset-0 bg-black/30 opacity-0 group-hover:opacity-100 transition-opacity flex items-center justify-center"><span class="material-symbols-outlined text-white text-xl">zoom_in</span></div>';
                previewGrid.appendChild(div);
            };})(i);
            reader.readAsDataURL(files[i]);
        }
        dropZone.querySelector('p.font-bold').textContent = files.length + ' image(s) ready to upload';
    } else {
        previewGrid.classList.add('hidden');
        imgCount.classList.add('hidden');
        dropZone.querySelector('p.font-bold').textContent = 'Drag & drop or click to upload';
    }
}

// Form validation
document.getElementById('step4Form').addEventListener('submit', function(e) {
    var btn = document.getElementById('submitBtn');
    btn.disabled = true;
    btn.querySelector('.btn-text').classList.add('invisible');
    btn.querySelector('.btn-loader').classList.remove('hidden');
    // Validate max file sizes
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
