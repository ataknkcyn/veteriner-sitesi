#!/usr/bin/env bash
# test-us006.sh — US-006: ekibimiz.html — Ekip sayfası (veteriner doktorlar)

PASS=0
FAIL=0

check() {
  local desc="$1"
  local result="$2"
  if [ "$result" = "0" ]; then
    echo "  ✅ PASS: $desc"
    PASS=$((PASS + 1))
  else
    echo "  ❌ FAIL: $desc"
    FAIL=$((FAIL + 1))
  fi
}

FILE="/Users/ataknkcyn/Desktop/veteriner-sitesi/ekibimiz.html"
CSS="/Users/ataknkcyn/Desktop/veteriner-sitesi/assets/css/styles.css"

echo ""
echo "=== US-006: ekibimiz.html — Ekip Sayfası Tests ==="
echo ""

# AC1: ekibimiz.html dosyası mevcut
test -f "$FILE"
check "ekibimiz.html dosyası mevcut" $?

# AC2: <nav> içeriyor
grep -q "<nav" "$FILE"
check "ekibimiz.html <nav> içeriyor" $?

# AC2: <footer> içeriyor
grep -q "<footer" "$FILE"
check "ekibimiz.html <footer> içeriyor" $?

# AC3: Nav'da Ekibimiz linki .active class taşıyor
grep -E 'href="ekibimiz\.html"[^>]*class="active"|class="active"[^>]*href="ekibimiz\.html"' "$FILE" > /dev/null 2>&1
check "Nav'da Ekibimiz linki .active class taşıyor" $?

# AC4: En az 4 doktor kartı mevcut (doktor-profil-kart)
COUNT=$(grep -c "doktor-profil-kart__isim" "$FILE" 2>/dev/null || echo "0")
[ "$COUNT" -ge 4 ]
check "En az 4 doktor kartı mevcut (bulundu: $COUNT)" $?

# AC5: Her kartta isim metni var (.doktor-profil-kart__isim)
grep -q "doktor-profil-kart__isim" "$FILE"
check "Doktor kart isim class'ı (.doktor-profil-kart__isim) mevcut" $?

# AC5: Her kartta unvan metni var (.doktor-profil-kart__unvan)
grep -q "doktor-profil-kart__unvan" "$FILE"
check "Doktor kart unvan class'ı (.doktor-profil-kart__unvan) mevcut" $?

# AC5: Her kartta uzmanlık alanı metni var (.doktor-profil-kart__uzmanlik)
grep -q "doktor-profil-kart__uzmanlik" "$FILE"
check "Doktor kart uzmanlık class'ı (.doktor-profil-kart__uzmanlik) mevcut" $?

# AC5: "Veteriner Hekim" unvanı var
grep -q "Veteriner Hekim" "$FILE"
check "\"Veteriner Hekim\" unvanı metni mevcut" $?

# AC6: Doktor kartları grid düzeninde (.ekip-grid class)
grep -q "ekip-grid" "$FILE"
check "Grid container class .ekip-grid mevcut" $?

# AC7: styles.css'e .ekip-grid responsive grid kuralı eklenmiş
grep -q "\.ekip-grid" "$CSS"
check "styles.css'de .ekip-grid tanımlı" $?

# AC7: styles.css'de .doktor-profil-kart tanımlı
grep -q "\.doktor-profil-kart" "$CSS"
check "styles.css'de .doktor-profil-kart tanımlı" $?

# Responsive: ekip-grid tablet (2-col) ve masaüstü (3-col) var
grep -E "repeat\(2,\s*1fr\)|repeat\(3,\s*1fr\)" "$CSS" | grep -q "ekip-grid\|1fr" 2>/dev/null
CSS_RESPONSIVE=$(grep -A3 "ekip-grid" "$CSS" | grep -c "1fr" 2>/dev/null)
[ "$CSS_RESPONSIVE" -ge 1 ]
check "styles.css'de ekip-grid responsive grid column kuralları mevcut" $?

# Hero-mini bölümü mevcut
grep -q "hero-mini" "$FILE"
check "Hero-mini bölümü mevcut" $?

# Hero-mini başlığı 'Ekibimiz' içeriyor
grep -q "hero-mini__title" "$FILE"
check "Hero-mini title class'ı (.hero-mini__title) mevcut" $?

grep -q "Ekibimiz" "$FILE"
check "'Ekibimiz' başlığı mevcut" $?

# nav.js script tag mevcut
grep -q "nav.js" "$FILE"
check "nav.js script tag'i mevcut" $?

# Fotoğraf placeholder var (img tag)
grep -q "<img" "$FILE"
check "Fotoğraf img tag'leri mevcut" $?

echo ""
echo "==================================="
echo "  PASS: $PASS | FAIL: $FAIL"
echo "==================================="
echo ""

if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
exit 0
