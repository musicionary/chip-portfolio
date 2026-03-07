document.addEventListener('DOMContentLoaded', function () {
  var elements = document.querySelectorAll('.scroll-fade');
  if (elements.length) {
    var observer = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (entry.isIntersecting) {
          entry.target.classList.add('is-visible');
        }
      });
    }, { rootMargin: '0px 0px -80px 0px', threshold: 0 });
    elements.forEach(function (el) { observer.observe(el); });
  }

  // Highlight nav link for the section in view
  var sectionIds = ['summary', 'experience', 'skills', 'contact'];
  var navLinks = document.querySelectorAll('.navbar-links a[href^="#"]');
  var sections = sectionIds.map(function (id) { return document.getElementById(id); }).filter(Boolean);

  function updateActiveNav() {
    var viewportHeight = window.innerHeight;
    var trigger = Math.round(viewportHeight * 0.35);
    var activeId = null;
    sections.forEach(function (section) {
      var rect = section.getBoundingClientRect();
      if (rect.top <= trigger && rect.bottom >= trigger) {
        activeId = section.id;
      }
    });
    if (!activeId) {
      sections.forEach(function (section) {
        var rect = section.getBoundingClientRect();
        if (rect.top <= trigger) activeId = section.id;
      });
    }
    if (!activeId && sections.length) activeId = sections[0].id;
    navLinks.forEach(function (link) {
      var href = link.getAttribute('href');
      if (href === '#' + activeId) {
        link.classList.add('is-active');
      } else {
        link.classList.remove('is-active');
      }
    });
  }

  window.addEventListener('scroll', function () {
    requestAnimationFrame(updateActiveNav);
  });
  updateActiveNav();
});
