#!/usr/bin/env bash
# test-us007.sh — US-007: iletisim.html acceptance tests

PASS=0
FAIL=0

check() {
  local desc="$1"
  local result="$2"
  if [ "$result" = "0" ]; then
    echo "  ✅ $desc"
    PASS=$((PASS + 1))
  else
    echo "  ❌ FAIL: $desc"
    FAIL=$((FAIL + 1))
  fi
}

echo ""
echo "======================================"
echo " US-007: iletisim.html Tests"
echo "======================================"
echo ""

FILE="iletisim.html"
CSS="assets/css/styles.css"
FORMJS="assets/js/form.js"

# 1. iletisim.html dosyası mevcut
test -f "$FILE"
check "iletisim.html dosyası mevcut" $?

# 2. <nav> etiketi içeriyor
grep -q "<nav" "$FILE" 2>/dev/null
check "iletisim.html <nav> içeriyor" $?

# 3. <footer> etiketi içeriyor
grep -q "<footer" "$FILE" 2>/dev/null
check "iletisim.html <footer> içeriyor" $?

# 4. Nav'da İletişim linki .active class taşıyor
grep -E 'href="iletisim\.html"[^>]*class="active"|class="active"[^>]*href="iletisim\.html"' "$FILE" 2>/dev/null | grep -q "İletişim"
check "Nav'da İletişim linki .active class taşıyor" $?

# 5. Ad Soyad alanı (type="text") mevcut
grep -qE 'type="text"' "$FILE" 2>/dev/null
check "Ad Soyad (type=text) alanı mevcut" $?

# 6. E-posta alanı (type="email") mevcut
grep -qE 'type="email"' "$FILE" 2>/dev/null
check "E-posta (type=email) alanı mevcut" $?

# 7. Telefon alanı (type="tel") mevcut
grep -qE 'type="tel"' "$FILE" 2>/dev/null
check "Telefon (type=tel) alanı mevcut" $?

# 8. Mesaj (textarea) mevcut
grep -q "<textarea" "$FILE" 2>/dev/null
check "Mesaj (textarea) alanı mevcut" $?

# 9. Gönder (submit) butonu mevcut
grep -qE 'type="submit"' "$FILE" 2>/dev/null
check "Gönder (type=submit) butonu mevcut" $?

# 10. Tüm form alanları required attribute taşıyor
# Her 4 input/textarea için required kontrolü
REQUIRED_COUNT=$(grep -Ec 'required' "$FILE" 2>/dev/null)
if [ "$REQUIRED_COUNT" -ge 4 ]; then
  check "Form alanları required attribute taşıyor (>= 4 bulundu)" 0
else
  check "Form alanları required attribute taşıyor (>= 4 bulundu, bulundu: $REQUIRED_COUNT)" 1
fi

# 11. assets/js/form.js dosyası mevcut
test -f "$FORMJS"
check "assets/js/form.js dosyası mevcut" $?

# 12. form.js form submit handler içeriyor
grep -q "submit" "$FORMJS" 2>/dev/null
check "form.js form submit handler içeriyor" $?

# 13. Başarı mesajı öğesi mevcut (form-success)
grep -qE 'form-success|teşekkür|Teşekkür' "$FILE" 2>/dev/null
check "Başarı mesajı öğesi (form-success veya teşekkür) mevcut" $?

# 14. Google Maps iframe veya .maps-placeholder mevcut
grep -q "maps-placeholder" "$FILE" 2>/dev/null
check ".maps-placeholder div mevcut" $?

grep -q "<iframe" "$FILE" 2>/dev/null
check "Google Maps <iframe> mevcut" $?

# 15. Klinik adresi sayfada mevcut
grep -qiE 'adres|Kadıköy|Örnek Mah|Klinik Caddesi' "$FILE" 2>/dev/null
check "Klinik adresi sayfada mevcut" $?

# 16. Telefon numarası sayfada mevcut
grep -qE '\(0212\)|0212|tel:' "$FILE" 2>/dev/null
check "Telefon numarası sayfada mevcut" $?

# 17. E-posta adresi sayfada mevcut
grep -q "info@vetklinik.com" "$FILE" 2>/dev/null
check "Klinik e-posta adresi sayfada mevcut" $?

# 18. styles.css'e .form-group kuralı eklenmiş
grep -q "\.form-group" "$CSS" 2>/dev/null
check "styles.css'de .form-group kuralı mevcut" $?

# 19. styles.css'e .maps-placeholder kuralı eklenmiş
grep -q "\.maps-placeholder" "$CSS" 2>/dev/null
check "styles.css'de .maps-placeholder kuralı mevcut" $?

# 20. styles.css'e .iletisim-grid kuralı eklenmiş
grep -q "\.iletisim-grid" "$CSS" 2>/dev/null
check "styles.css'de .iletisim-grid kuralı mevcut" $?

# 21. node --check assets/js/form.js hatasız geçiyor
node --check "$FORMJS" 2>/dev/null
check "node --check assets/js/form.js hatasız" $?

# 22. form.js assets/js/ dizininden yükleniyor (iletisim.html'de script tag)
grep -q "assets/js/form.js" "$FILE" 2>/dev/null
check "iletisim.html form.js'i yüklüyor" $?

echo ""
echo "======================================"
echo " Sonuç: $PASS geçti, $FAIL başarısız"
echo "======================================"
echo ""

if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
exit 0
