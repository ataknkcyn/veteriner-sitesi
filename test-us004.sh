#!/usr/bin/env bash
# test-us004.sh — US-004: Ekip özeti ve İletişim CTA bölümleri

PASS=0
FAIL=0
RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'

check() {
  local desc="$1"
  local cmd="$2"
  if eval "$cmd" > /dev/null 2>&1; then
    echo -e "${GREEN}✓${NC} $desc"
    PASS=$((PASS + 1))
  else
    echo -e "${RED}✗${NC} $desc"
    FAIL=$((FAIL + 1))
  fi
}

echo "=== US-004: Ekip özeti ve İletişim CTA Tests ==="
echo ""

# AC1: index.html içinde .ekip-ozet class'lı section mevcut
check "AC1: index.html içinde .ekip-ozet class'lı section mevcut" \
  "grep -E 'class=\"[^\"]*ekip-ozet[^\"]*\"' /Users/ataknkcyn/Desktop/veteriner-sitesi/index.html"

# AC2: En az 2 doktor kartı mevcut (isim ve unvan içeriyor)
check "AC2a: En az 2 .doktor-kart elementi var" \
  "[ \$(grep -c 'class=\"card doktor-kart\"' /Users/ataknkcyn/Desktop/veteriner-sitesi/index.html) -ge 2 ]"

check "AC2b: Doktor kartlarında .doktor-kart__isim class'ı var" \
  "grep -q 'doktor-kart__isim' /Users/ataknkcyn/Desktop/veteriner-sitesi/index.html"

check "AC2c: Doktor kartlarında .doktor-kart__unvan class'ı var" \
  "grep -q 'doktor-kart__unvan' /Users/ataknkcyn/Desktop/veteriner-sitesi/index.html"

# AC3: 'Tüm Ekibimiz' butonu veya linki ekibimiz.html'e yönlendiriyor
check "AC3: 'Tüm Ekibimiz' linki ekibimiz.html'e yönlendiriyor" \
  "grep -E 'href=\"ekibimiz\.html\"[^>]*>.*Tüm Ekibimiz|Tüm Ekibimiz.*href=\"ekibimiz\.html\"' /Users/ataknkcyn/Desktop/veteriner-sitesi/index.html"

# AC4: index.html içinde .iletisim-cta class'lı section mevcut
check "AC4: index.html içinde .iletisim-cta class'lı section mevcut" \
  "grep -E 'class=\"[^\"]*iletisim-cta[^\"]*\"' /Users/ataknkcyn/Desktop/veteriner-sitesi/index.html"

# AC5: İletişim CTA bölümünde iletisim.html'e yönlendiren btn-primary buton mevcut
check "AC5: İletişim CTA içinde iletisim.html'e btn-primary ile link var" \
  "grep -E 'href=\"iletisim\.html\".*btn-primary|btn-primary.*href=\"iletisim\.html\"' /Users/ataknkcyn/Desktop/veteriner-sitesi/index.html"

# AC6: styles.css'e .iletisim-cta kuralı (arka plan rengi) eklenmiş
check "AC6: styles.css'te .iletisim-cta background-color kuralı var" \
  "grep -A 5 '\.iletisim-cta {' /Users/ataknkcyn/Desktop/veteriner-sitesi/assets/css/styles.css | grep -q 'background-color'"

# AC7a: styles.css'te .ekip-ozet kuralı var
check "AC7a: styles.css'te .ekip-ozet CSS kuralı var" \
  "grep -q '\.ekip-ozet' /Users/ataknkcyn/Desktop/veteriner-sitesi/assets/css/styles.css"

# AC7b: styles.css'te .doktor-kart kuralı var
check "AC7b: styles.css'te .doktor-kart CSS kuralı var" \
  "grep -q '\.doktor-kart' /Users/ataknkcyn/Desktop/veteriner-sitesi/assets/css/styles.css"

# AC8: Typecheck (HTML well-formed)
check "AC8: index.html DOCTYPE var" \
  "grep -q '<!DOCTYPE html>' /Users/ataknkcyn/Desktop/veteriner-sitesi/index.html"

check "AC8b: index.html <html> ve </html> tag'leri var" \
  "grep -q '<html' /Users/ataknkcyn/Desktop/veteriner-sitesi/index.html && grep -q '</html>' /Users/ataknkcyn/Desktop/veteriner-sitesi/index.html"

check "AC8c: styles.css link'i index.html'de var" \
  "grep -q 'assets/css/styles.css' /Users/ataknkcyn/Desktop/veteriner-sitesi/index.html"

check "AC8d: nav.js script'i index.html'de var" \
  "grep -q 'assets/js/nav.js' /Users/ataknkcyn/Desktop/veteriner-sitesi/index.html"

echo ""
echo "=== Results: ${PASS} passed, ${FAIL} failed ==="

if [ $FAIL -eq 0 ]; then
  echo -e "${GREEN}All tests passed!${NC}"
  exit 0
else
  exit 1
fi
