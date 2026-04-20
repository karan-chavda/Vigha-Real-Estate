<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<script>if(localStorage.getItem('vigha-dark')==='true')document.documentElement.classList.add('dark');</script>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries,typography"></script>
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
<script>
    tailwind.config = {
        darkMode: "class",
        theme: {
            extend: {
                colors: {
                    primary: "#0f766e",
                    "primary-dark": "#0d5a54",
                    "primary-light": "#14b8a6",
                    accent: "#f59e0b",
                    "background-light": "#f1f5f9",
                    "background-dark": "#0f172a",
                    "surface-dark": "#1e293b",
                },
                fontFamily: {
                    sans: ["Plus Jakarta Sans", "Inter", "sans-serif"],
                    display: ["Plus Jakarta Sans", "sans-serif"],
                },
                borderRadius: {
                    DEFAULT: "0.5rem",
                    'lg': '0.75rem',
                    'xl': '1rem',
                    '2xl': '1.25rem',
                    '3xl': '1.5rem',
                },
                animation: {
                    'fade-in': 'fadeIn 0.5s ease-out',
                    'slide-up': 'slideUp 0.4s ease-out',
                    'pulse-soft': 'pulseSoft 2s ease-in-out infinite',
                },
                keyframes: {
                    fadeIn: { '0%': { opacity: '0' }, '100%': { opacity: '1' } },
                    slideUp: { '0%': { opacity: '0', transform: 'translateY(12px)' }, '100%': { opacity: '1', transform: 'translateY(0)' } },
                    pulseSoft: { '0%, 100%': { opacity: '1' }, '50%': { opacity: '0.7' } },
                }
            },
        },
    };
</script>
<style>
    body { font-family: 'Plus Jakarta Sans', sans-serif; transition: background-color 0.3s ease; }
    .custom-scrollbar::-webkit-scrollbar { width: 6px; }
    .custom-scrollbar::-webkit-scrollbar-track { background: transparent; }
    .custom-scrollbar::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 10px; }
    .dark .custom-scrollbar::-webkit-scrollbar-thumb { background: #334155; }
    .filled { font-variation-settings: 'FILL' 1; }
    input[type="number"]::-webkit-inner-spin-button, input[type="number"]::-webkit-outer-spin-button {
        -webkit-appearance: none; margin: 0;
    }
    .status-badge { padding: 2px 10px; border-radius: 9999px; font-size: 0.75rem; font-weight: 600; display: inline-flex; align-items: center; gap: 4px; }
    .status-active { background-color: #dcfce7; color: #166534; }
    .status-inactive { background-color: #f1f5f9; color: #64748b; }
    .status-banned { background-color: #fee2e2; color: #991b1b; }
    .status-pending { background-color: #fef9c3; color: #854d0e; }
    .status-sold { background-color: #f1f5f9; color: #475569; }
    .glass { background: rgba(255,255,255,0.08); backdrop-filter: blur(12px); border: 1px solid rgba(255,255,255,0.12); }
    .card-hover { transition: all 0.3s cubic-bezier(0.4,0,0.2,1); }
    .card-hover:hover { transform: translateY(-4px); box-shadow: 0 20px 25px -5px rgba(0,0,0,0.1), 0 8px 10px -6px rgba(0,0,0,0.1); }
    .input-field {
        width: 100%; padding: 0.75rem 1rem; background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 0.75rem;
        font-size: 0.875rem; transition: all 0.2s; outline: none;
    }
    .input-field:focus { border-color: #0f766e; box-shadow: 0 0 0 3px rgba(15,118,110,0.1); background: white; }
    .dark .input-field { background: #1e293b; border-color: #334155; color: white; }
    .dark .input-field:focus { background: #0f172a; border-color: #0f766e; }
    .btn-primary {
        padding: 0.75rem 1.5rem; background: #0f766e; color: white; font-weight: 700; border-radius: 0.75rem;
        border: none; cursor: pointer; transition: all 0.2s; display: inline-flex; align-items: center; gap: 0.5rem;
    }
    .btn-primary:hover { background: #0d5a54; transform: translateY(-1px); box-shadow: 0 4px 12px rgba(15,118,110,0.3); }
    .btn-primary:active { transform: scale(0.98); }
    .match-ring {
        width: 48px; height: 48px; border-radius: 50%; display: flex; align-items: center; justify-content: center;
        position: relative;
    }
    .match-ring::before {
        content: ''; position: absolute; inset: 3px; border-radius: 50%; background: white;
    }
    .dark .match-ring::before { background: #1e293b; }
    .match-ring span { position: relative; font-size: 12px; font-weight: 800; }
    /* Toast */
    .toast-container { position: fixed; top: 80px; right: 20px; z-index: 9999; display: flex; flex-direction: column; gap: 8px; }
    .toast { padding: 12px 20px; border-radius: 12px; color: white; font-size: 14px; font-weight: 600;
             animation: slideUp 0.3s ease-out; box-shadow: 0 8px 24px rgba(0,0,0,0.15); display: flex; align-items: center; gap: 8px; }
    .toast-success { background: linear-gradient(135deg, #059669, #10b981); }
    .toast-error { background: linear-gradient(135deg, #dc2626, #ef4444); }
    .toast-info { background: linear-gradient(135deg, #0f766e, #14b8a6); }
    /* Input primary style (used by new forms) */
    .input-primary {
        width: 100%; padding: 0.625rem 0.875rem; background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 0.75rem;
        font-size: 0.875rem; transition: all 0.2s; outline: none;
    }
    .input-primary:focus { border-color: #0f766e; box-shadow: 0 0 0 3px rgba(15,118,110,0.1); background: white; }
    .dark .input-primary { background: #1e293b; border-color: #334155; color: white; }
    .dark .input-primary:focus { background: #0f172a; border-color: #0f766e; }
    /* Validation */
    .field-error { border-color: #ef4444 !important; }
    .field-success { border-color: #10b981 !important; }
    .error-text { color: #ef4444; font-size: 12px; margin-top: 4px; display: none; }
    .error-text.visible { display: block; }
    /* Skeleton loading */
    .skeleton { background: linear-gradient(90deg, #f1f5f9 25%, #e2e8f0 50%, #f1f5f9 75%); background-size: 200% 100%;
                animation: shimmer 1.5s infinite; border-radius: 8px; }
    /* Print-friendly styles for property brochure */
    @media print {
        body { background: white !important; color: black !important; }
        nav, .toast-container, footer, .fixed { display: none !important; }
        .shadow-sm, .shadow-md { box-shadow: none !important; }
        .card-hover:hover { transform: none; }
    }
    @keyframes shimmer { 0% { background-position: 200% 0; } 100% { background-position: -200% 0; } }
</style>
<div class="toast-container" id="toastContainer"></div>
<script>
function showToast(message, type) {
    var container = document.getElementById('toastContainer');
    var toast = document.createElement('div');
    toast.className = 'toast toast-' + (type || 'info');
    toast.innerHTML = '<span class="material-symbols-outlined text-[18px]">' +
        (type === 'success' ? 'check_circle' : type === 'error' ? 'error' : 'info') + '</span>' + message;
    container.appendChild(toast);
    setTimeout(function() { toast.style.opacity = '0'; toast.style.transform = 'translateY(-10px)'; toast.style.transition = 'all 0.3s';
        setTimeout(function() { toast.remove(); }, 300);
    }, 3000);
}
function validateEmail(email) { return /^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/.test(email); }
function validateMobile(m) { return !m || /^[0-9]{10}$/.test(m); }
function validatePassword(p) { return p && p.length >= 8 && /[A-Z]/.test(p) && /\d/.test(p); }
function showFieldError(field, msg) {
    field.classList.add('field-error'); field.classList.remove('field-success');
    var err = field.parentElement.querySelector('.error-text');
    if (err) { err.textContent = msg; err.classList.add('visible'); }
}
function clearFieldError(field) {
    field.classList.remove('field-error'); field.classList.add('field-success');
    var err = field.parentElement.querySelector('.error-text');
    if (err) { err.classList.remove('visible'); }
}
</script>
