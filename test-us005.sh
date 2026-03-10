#!/usr/bin/env bash
# test-us005.sh — Acceptance tests for US-005: hizmetler.html

PASS=0
FAIL=0
RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'

check() {
  local desc="$1"
  local result="$2"
  if [ "$result" -eq 0 ]; then
    echo -e "  ${GREEN}✓${NC} $desc"
    PASS=$((PASS + 1))
  else
    echo -e "  ${RED}✗${NC} $desc"
    FAIL=$((FAIL + 1))
  fi
}

echo ""
echo "=== US-005: hizmetler.html — Hizmetler Sayfası ==="
echo ""

FILE="hizmetler.html"
CSS="assets/css/styles.css"

# AC 1: hizmetler.html exists
[ -f "$FILE" ]
check "hizmetler.html dosyası mevcut" $?

# AC 2a: contains <nav>
grep -q "<nav" "$FILE" 2>/dev/null
check "hizmetler.html <nav> içeriyor" $?

# AC 2b: contains <footer>
grep -q "<footer" "$FILE" 2>/dev/null
check "hizmetler.html <footer> içeriyor" $?

# AC 3: Hizmetler link has .active class
grep -E 'href="hizmetler\.html"[^>]*class="active"|class="active"[^>]*href="hizmetler\.html"' "$FILE" 2>/dev/null | grep -q .
check "Nav'da Hizmetler linki .active class taşıyor" $?

# AC 4: 5 hizmet bölümü mevcut
grep -qiE 'Muayene|muayene' "$FILE" 2>/dev/null
check "Muayene bölümü mevcut" $?

grep -qiE 'Aşılama|asilama' "$FILE" 2>/dev/null
check "Aşılama bölümü mevcut" $?

grep -qiE 'Cerrahi' "$FILE" 2>/dev/null
check "Cerrahi bölümü mevcut" $?

grep -qiE 'Diş Tedavisi|dis-tedavisi' "$FILE" 2>/dev/null
check "Diş Tedavisi bölümü mevcut" $?

grep -qiE 'Acil' "$FILE" 2>/dev/null
check "Acil Servis bölümü mevcut" $?

# AC 5: her hizmet kartında başlık ve açıklama
grep -q "hizmet-detay-kart__baslik" "$FILE" 2>/dev/null
check "Hizmet kartı başlık class'ı (hizmet-detay-kart__baslik) mevcut" $?

grep -q "hizmet-detay-kart__aciklama" "$FILE" 2>/dev/null
check "Hizmet kartı açıklama class'ı (hizmet-detay-kart__aciklama) mevcut" $?

# AC 6: Her hizmet kartında <ul> var
UL_COUNT=$(grep -c "<ul" "$FILE" 2>/dev/null || echo 0)
[ "$UL_COUNT" -ge 5 ]
check "En az 5 <ul> listesi mevcut (her hizmet için)" $?

# AC 7: styles.css has .hero-mini rule
grep -q "\.hero-mini" "$CSS" 2>/dev/null
check "styles.css'de .hero-mini kuralı mevcut" $?

grep -q "\.hizmet-detay-kart" "$CSS" 2>/dev/null
check "styles.css'de .hizmet-detay-kart kuralı mevcut" $?

# Extra: hero-mini has 300px height
grep -E "height\s*:\s*300px" "$CSS" 2>/dev/null | grep -q .
check "hero-mini height 300px olarak tanımlı" $?

# Extra: nav.js script included
grep -q "nav\.js" "$FILE" 2>/dev/null
check "assets/js/nav.js script dahil edilmiş" $?

# Extra: DOCTYPE and lang=tr
grep -q '<!DOCTYPE html>' "$FILE" 2>/dev/null
check "DOCTYPE html mevcut" $?

grep -q 'lang="tr"' "$FILE" 2>/dev/null
check 'lang="tr" tanımlı' $?

echo ""
echo "=== SONUÇ: $PASS geçti, $FAIL başarısız ==="
echo ""

if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
exit 0
