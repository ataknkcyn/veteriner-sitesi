/**
 * form.js — İletişim formu client-side doğrulama ve gönderim işleyicisi
 * VetKlinik - US-007
 */

(function () {
  'use strict';

  /**
   * Bir form alanını doğrular. Hata varsa hata mesajı gösterir, yoksa temizler.
   * @param {HTMLInputElement|HTMLTextAreaElement} field
   * @returns {boolean} Alan geçerliyse true
   */
  function validateField(field) {
    var errorEl = document.getElementById('error-' + field.id);
    var value = field.value.trim();
    var isValid = true;
    var errorMsg = '';

    if (!value) {
      isValid = false;
      errorMsg = 'Bu alan zorunludur.';
    } else if (field.type === 'email') {
      // Basit e-posta formatı kontrolü
      var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      if (!emailPattern.test(value)) {
        isValid = false;
        errorMsg = 'Geçerli bir e-posta adresi girin.';
      }
    }

    if (errorEl) {
      errorEl.textContent = errorMsg;
      errorEl.style.display = errorMsg ? 'block' : 'none';
    }

    field.setAttribute('aria-invalid', isValid ? 'false' : 'true');
    return isValid;
  }

  /**
   * Form submit handler — tüm alanları doğrular, başarılıysa teşekkür mesajı gösterir.
   */
  function handleFormSubmit(event) {
    event.preventDefault();

    var form = event.target;
    var adSoyadField = document.getElementById('ad-soyad');
    var epostaField = document.getElementById('eposta');
    var telefonField = document.getElementById('telefon');
    var mesajField = document.getElementById('mesaj');
    var successEl = document.getElementById('form-success');

    var isValid = true;

    // Her alanı doğrula
    if (!validateField(adSoyadField)) isValid = false;
    if (!validateField(epostaField)) isValid = false;
    if (!validateField(telefonField)) isValid = false;
    if (!validateField(mesajField)) isValid = false;

    if (!isValid) {
      // İlk hatalı alana odaklan
      var firstError = form.querySelector('[aria-invalid="true"]');
      if (firstError) firstError.focus();
      return;
    }

    // Başarılı gönderim — formu gizle, başarı mesajını göster
    form.style.display = 'none';
    if (successEl) {
      successEl.style.display = 'block';
      successEl.focus();
    }
  }

  /**
   * Sayfa yüklendiğinde formu başlat.
   */
  function init() {
    var form = document.getElementById('iletisim-form');
    if (!form) return;

    form.addEventListener('submit', handleFormSubmit);

    // Anlık doğrulama: kullanıcı alandan çıktığında kontrol et
    var fields = form.querySelectorAll('input, textarea');
    for (var i = 0; i < fields.length; i++) {
      fields[i].addEventListener('blur', function () {
        validateField(this);
      });
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
