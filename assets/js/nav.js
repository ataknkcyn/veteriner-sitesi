/**
 * nav.js — Hamburger menu toggle
 * Adds/removes .nav-open on the <nav> element when the hamburger button is clicked.
 */
(function () {
  'use strict';

  document.addEventListener('DOMContentLoaded', function () {
    var hamburger = document.querySelector('.nav__hamburger');
    var nav = document.querySelector('.nav');

    if (!hamburger || !nav) return;

    hamburger.addEventListener('click', function () {
      nav.classList.toggle('nav-open');

      // Update aria-expanded for accessibility
      var expanded = nav.classList.contains('nav-open');
      hamburger.setAttribute('aria-expanded', String(expanded));
    });

    // Close nav when a link is clicked (mobile UX)
    var links = nav.querySelectorAll('.nav__links a');
    links.forEach(function (link) {
      link.addEventListener('click', function () {
        nav.classList.remove('nav-open');
        hamburger.setAttribute('aria-expanded', 'false');
      });
    });

    // Close nav on outside click
    document.addEventListener('click', function (e) {
      if (!nav.contains(e.target)) {
        nav.classList.remove('nav-open');
        hamburger.setAttribute('aria-expanded', 'false');
      }
    });
  });
})();
