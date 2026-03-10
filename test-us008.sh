#!/usr/bin/env bash
# test-us008.sh — Cross-page entegrasyon testi (US-008)
# Tüm 4 sayfada nav, meta, CSS/JS include ve aktif link kontrolü

PASS=0
FAIL=0
ERRORS=()

check() {
  local desc="$1"
  local result="$2"
  if [ "$result" -eq 0 ]; then
    echo "  ✓ $desc"
    PASS=$((PASS + 1))
  else
    echo "  ✗ $desc"
    FAIL=$((FAIL + 1))
    ERRORS+=("$desc")
  fi
}

PAGES=("index.html" "hizmetler.html" "ekibimiz.html" "iletisim.html")
ACTIVE_LINKS=("index.html" "hizmetler.html" "ekibimiz.html" "iletisim.html")
ACTIVE_TEXTS=("Ana Sayfa" "Hizmetler" "Ekibimiz" "İletişim")
TITLES=("Ana Sayfa" "Hizmetler" "Ekibimiz" "İletişim")

echo "================================"
echo "US-008: Cross-page Entegrasyon Testi"
echo "================================"
echo ""

# AC1: 4 HTML dosyası mevcut
echo "AC1: 4 HTML dosyası mevcut"
for page in "${PAGES[@]}"; do
  [ -f "$page" ]
  check "  $page mevcut" $?
done

echo ""
echo "AC2: Her sayfada <meta charset='UTF-8'>"
for page in "${PAGES[@]}"; do
  grep -qi 'meta charset' "$page"
  check "$page — charset meta" $?
done

echo ""
echo "AC3: Her sayfada <meta name='viewport'>"
for page in "${PAGES[@]}"; do
  grep -qi 'meta name="viewport"' "$page"
  check "$page — viewport meta" $?
done

echo ""
echo "AC4: Her sayfada assets/css/styles.css link"
for page in "${PAGES[@]}"; do
  grep -q 'assets/css/styles.css' "$page"
  check "$page — styles.css link" $?
done

echo ""
echo "AC5: Her sayfada assets/js/nav.js script"
for page in "${PAGES[@]}"; do
  grep -q 'assets/js/nav.js' "$page"
  check "$page — nav.js script" $?
done

echo ""
echo "AC6: Her sayfanın <title>'ı sayfaya özgü Türkçe metin"
for i in "${!PAGES[@]}"; do
  page="${PAGES[$i]}"
  title_text="${TITLES[$i]}"
  grep -q "<title>" "$page" && grep -q "$title_text" "$page"
  check "$page — title içeriyor: '$title_text'" $?
done

echo ""
echo "AC7: Her sayfada doğru nav linki .active class taşıyor"
for i in "${!PAGES[@]}"; do
  page="${PAGES[$i]}"
  active_href="${ACTIVE_LINKS[$i]}"
  # Check that the active link href is on the same line as class="active"
  grep -q "href=\"${active_href}\"[^>]*class=\"active\"\|class=\"active\"[^>]*href=\"${active_href}\"" "$page"
  check "$page — ${active_href} active class" $?
done

echo ""
echo "AC8: Hiçbir href geçersiz (404) dosyaya yönlenmiyor"
VALID_FILES=("index.html" "hizmetler.html" "ekibimiz.html" "iletisim.html" "assets/css/styles.css" "assets/js/nav.js" "assets/js/form.js")
for page in "${PAGES[@]}"; do
  # Extract local file hrefs (not http/tel/mailto/#)
  local_hrefs=$(grep -oE 'href="[^"#]+"' "$page" | grep -v '^href="http\|^href="tel:\|^href="mailto:' | sed 's/href="//;s/"//')
  all_valid=0
  for href in $local_hrefs; do
    if [ ! -f "$href" ]; then
      echo "    ✗ Broken href '$href' in $page"
      all_valid=1
    fi
  done
  check "$page — tüm lokal href'ler geçerli" $all_valid
done

echo ""
echo "AC9: Her sayfada footer mevcut"
for page in "${PAGES[@]}"; do
  grep -q '<footer' "$page"
  check "$page — footer mevcut" $?
done

echo ""
echo "AC10: Nav menüde 4 ana link mevcut (her sayfada)"
for page in "${PAGES[@]}"; do
  count=$(grep -c 'href="index.html"\|href="hizmetler.html"\|href="ekibimiz.html"\|href="iletisim.html"' "$page")
  # nav has at least 4 links (may appear in footer too, so >=4)
  [ "$count" -ge 4 ]
  check "$page — nav'da 4+ ana link" $?
done

echo ""
echo "AC11: Her sayfada <nav> elementi mevcut"
for page in "${PAGES[@]}"; do
  grep -q '<nav' "$page"
  check "$page — nav elementi" $?
done

echo ""
echo "AC12: Her sayfada responsive: meta viewport content doğru"
for page in "${PAGES[@]}"; do
  grep -qi 'width=device-width' "$page"
  check "$page — width=device-width" $?
done

echo ""
echo "================================"
echo "SONUÇ: $PASS geçti / $((PASS + FAIL)) toplam"
if [ ${#ERRORS[@]} -gt 0 ]; then
  echo "BAŞARISIZ:"
  for err in "${ERRORS[@]}"; do
    echo "  - $err"
  done
  echo "================================"
  exit 1
else
  echo "Tüm testler geçti! ✓"
  echo "================================"
  exit 0
fi
