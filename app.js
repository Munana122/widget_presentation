/* =====================================================
   Widget Presentation — app.js
   ===================================================== */

// ── Dark Mode Toggle ──────────────────────────────────
function toggleDarkMode(toggleEl) {
  toggleEl.classList.toggle('toggle-on');
  document.body.classList.toggle('dark-mode');
}

// ── Navbar mobile toggle ──────────────────────────────
function toggleNav() {
  const links = document.querySelector('.nav-links');
  if (!links) return;
  if (links.style.display === 'flex') {
    links.style.display = '';
  } else {
    links.style.display = 'flex';
    links.style.flexDirection = 'column';
    links.style.position = 'absolute';
    links.style.top = 'var(--navbar-height)';
    links.style.left = '0';
    links.style.right = '0';
    links.style.background = 'var(--bg-surface)';
    links.style.padding = '1rem 1.5rem';
    links.style.borderBottom = '1px solid var(--border-color)';
    links.style.boxShadow = 'var(--shadow-md)';
    links.style.zIndex = '99';
  }
}

// Close mobile nav when a link is clicked
document.addEventListener('DOMContentLoaded', function () {
  document.querySelectorAll('.nav-links a').forEach(function (link) {
    link.addEventListener('click', function () {
      const links = document.querySelector('.nav-links');
      if (links) links.style.display = '';
    });
  });
});

// ── Modal ─────────────────────────────────────────────
function openModal(id) {
  const overlay = document.getElementById(id);
  if (!overlay) return;
  overlay.classList.add('open');
  document.body.style.overflow = 'hidden';
  // Focus first focusable element
  const focusable = overlay.querySelector('button, [href], input, select, textarea, [tabindex]:not([tabindex="-1"])');
  if (focusable) focusable.focus();
}

function closeModal(id) {
  const overlay = document.getElementById(id);
  if (!overlay) return;
  overlay.classList.remove('open');
  document.body.style.overflow = '';
}

function closeOnOverlay(event, id) {
  if (event.target === event.currentTarget) closeModal(id);
}

// Close modal on Escape key
document.addEventListener('keydown', function (e) {
  if (e.key === 'Escape') {
    document.querySelectorAll('.modal-overlay.open').forEach(function (el) {
      closeModal(el.id);
    });
  }
});

// ── Tabs ──────────────────────────────────────────────
function switchTab(btn, panelId) {
  const header = btn.closest('.tabs-header');
  const body   = btn.closest('.tabs-widget').querySelector('.tabs-body');
  if (!header || !body) return;

  header.querySelectorAll('.tab-btn').forEach(function (b) { b.classList.remove('active'); });
  body.querySelectorAll('.tab-panel').forEach(function (p) { p.classList.remove('active'); });

  btn.classList.add('active');
  const panel = document.getElementById(panelId);
  if (panel) panel.classList.add('active');
}

// ── Accordion ─────────────────────────────────────────
function toggleAccordion(btn) {
  const body = btn.nextElementSibling;
  if (!body) return;
  const isOpen = btn.classList.contains('open');

  // Close all in same accordion
  const accordion = btn.closest('.accordion');
  if (accordion) {
    accordion.querySelectorAll('.accordion-header.open').forEach(function (h) {
      h.classList.remove('open');
      if (h.nextElementSibling) h.nextElementSibling.classList.remove('open');
    });
  }

  if (!isOpen) {
    btn.classList.add('open');
    body.classList.add('open');
  }
}

// ── Password toggle ───────────────────────────────────
function togglePassword(inputId, btn) {
  const input = document.getElementById(inputId);
  if (!input) return;
  if (input.type === 'password') {
    input.type = 'text';
    btn.textContent = '🙈';
  } else {
    input.type = 'password';
    btn.textContent = '👁';
  }
}

// ── Character count for textarea ──────────────────────
document.addEventListener('DOMContentLoaded', function () {
  const ta = document.getElementById('message-textarea');
  const cc = document.getElementById('char-count');
  if (!ta || !cc) return;
  ta.addEventListener('input', function () {
    const n = ta.value.length;
    cc.textContent = n + ' / 200 characters';
    if (n > 200) {
      cc.style.color = 'var(--color-danger)';
    } else {
      cc.style.color = '';
    }
  });
});

// ── Progress bar animation ────────────────────────────
function animateBars() {
  const bars = document.querySelectorAll('.progress-bar');
  bars.forEach(function (bar) {
    const original = bar.style.width;
    bar.style.width = '0%';
    setTimeout(function () { bar.style.width = original; }, 50);
  });
}

// ── Step progress ─────────────────────────────────────
let currentStep = 2; // 0-indexed: step 3 is active (index 2)

function updateSteps() {
  const steps = document.querySelectorAll('#steps-widget .step');
  steps.forEach(function (step, i) {
    step.classList.remove('step-done', 'step-active');
    if (i < currentStep) {
      step.classList.add('step-done');
      step.querySelector('.step-dot').textContent = '✓';
    } else if (i === currentStep) {
      step.classList.add('step-active');
      step.querySelector('.step-dot').textContent = String(i + 1);
    } else {
      step.querySelector('.step-dot').textContent = String(i + 1);
    }
  });
}

function stepForward() {
  const steps = document.querySelectorAll('#steps-widget .step');
  if (currentStep < steps.length - 1) {
    currentStep++;
    updateSteps();
  }
}

function stepBack() {
  if (currentStep > 0) {
    currentStep--;
    updateSteps();
  }
}

// ── Tags ──────────────────────────────────────────────
document.addEventListener('DOMContentLoaded', function () {
  // Store original tags HTML for reset
  const container = document.getElementById('tags-container');
  if (container) {
    window._originalTagsHTML = container.innerHTML;
  }
});

function removeTag(btn) {
  const tag = btn.closest('[data-tag]');
  if (tag) {
    tag.style.transform = 'scale(0)';
    tag.style.opacity = '0';
    tag.style.transition = 'transform 0.15s ease, opacity 0.15s ease';
    setTimeout(function () { tag.remove(); }, 150);
  }
}

function resetTags() {
  const container = document.getElementById('tags-container');
  if (container && window._originalTagsHTML) {
    container.innerHTML = window._originalTagsHTML;
  }
}

// ── Pagination ────────────────────────────────────────
function setPage(btn) {
  if (btn.classList.contains('page-ellipsis')) return;
  const pagination = btn.closest('.pagination');
  if (!pagination) return;
  pagination.querySelectorAll('.page-btn').forEach(function (b) { b.classList.remove('page-active'); });
  btn.classList.add('page-active');
}

// ── Loading button simulation ─────────────────────────
function simulateLoad(btn) {
  btn.disabled = true;
  btn.innerHTML = '<span class="spinner-sm"></span> Loading…';
  setTimeout(function () {
    btn.disabled = false;
    btn.innerHTML = '✓ Done!';
    btn.classList.remove('btn-primary');
    btn.classList.add('btn-success');
    setTimeout(function () {
      btn.innerHTML = '<span class="spinner-sm"></span> Loading…';
      btn.classList.remove('btn-success');
      btn.classList.add('btn-primary');
    }, 2000);
  }, 2000);
}

// ── Toast notifications ───────────────────────────────
const TOASTS = {
  info:    { icon: 'ℹ️',  title: 'Information',   msg: 'Your session will expire in 5 minutes.' },
  success: { icon: '✅',  title: 'Success',        msg: 'Changes saved successfully!'           },
  warning: { icon: '⚠️',  title: 'Warning',        msg: 'You are approaching your storage limit.' },
  error:   { icon: '🚫',  title: 'Error',          msg: 'Failed to connect. Please try again.'  },
};

function showToast(type) {
  const data = TOASTS[type] || TOASTS.info;
  const container = document.getElementById('toast-container');
  if (!container) return;

  const toast = document.createElement('div');
  toast.className = 'toast toast-' + type;
  toast.setAttribute('role', 'alert');
  toast.innerHTML =
    '<span>' + data.icon + '</span>' +
    '<div class="toast-content">' +
      '<div class="toast-title">' + data.title + '</div>' +
      '<div class="toast-msg">' + data.msg + '</div>' +
    '</div>' +
    '<button class="toast-close" onclick="removeToast(this)" aria-label="Close">×</button>';

  container.appendChild(toast);

  // Auto-remove after 4 s
  setTimeout(function () { removeToast(toast.querySelector('.toast-close')); }, 4000);
}

function removeToast(closeBtn) {
  const toast = closeBtn ? closeBtn.closest('.toast') : null;
  if (!toast || toast.classList.contains('removing')) return;
  toast.classList.add('removing');
  setTimeout(function () { if (toast.parentNode) toast.parentNode.removeChild(toast); }, 200);
}
