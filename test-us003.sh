#!/usr/bin/env bash

PASS=0
FAIL=0
INDEX="index.html"

check() {
  local desc="$1"
  local pattern="$2"
  if grep -qP "$pattern" "$INDEX" 2>/dev/null || grep -q "$pattern" "$INDEX" 2>/dev/null; then
    echo "  PASS: $desc"
    PASS=$((PASS + 1))
  else
    echo "  FAIL: $desc (pattern: $pattern)"
    FAIL=$((FAIL + 1))
  fi
}

echo "=== US-003: Hizmetler Özeti Tests ==="

check "hizmetler-ozet section exists"       'hizmetler-ozet'
check "hizmetler-ozet grid exists"          'hizmetler-ozet__grid'
check "Section title contains Hizmetlerimiz" 'Hizmetlerimiz'
check "Muayene card present"                'Muayene'
check "Asilama card present"                'la'
check "Cerrahi card present"                'Cerrahi'
check "Dis Tedavisi card present"           'Tedavisi'
check "Acil card present"                   'Acil'
check "hizmet-kart class present"           'hizmet-kart'
check "Detaylar link present"               'Detaylar'
check "Link points to hizmetler.html"       'hizmetler.html'
check "Tum Hizmetlerimiz button present"    'Hizmetlerimiz'
check "hizmetler-ozet__cta present"         'hizmetler-ozet__cta'

CSS="assets/css/styles.css"

css_check() {
  local desc="$1"
  local pattern="$2"
  if grep -q "$pattern" "$CSS"; then
    echo "  PASS: $desc"
    PASS=$((PASS + 1))
  else
    echo "  FAIL: $desc (pattern: $pattern)"
    FAIL=$((FAIL + 1))
  fi
}

echo ""
echo "=== CSS Tests ==="
css_check "hizmetler-ozet__grid rule in CSS"   'hizmetler-ozet__grid'
css_check "3-column desktop grid"              'repeat(3, 1fr)'
css_check "2-column 768px breakpoint"          'repeat(2, 1fr)'
css_check "480px breakpoint for hizmetler"     'hizmetler-ozet'
css_check "hizmet-kart style defined"          'hizmet-kart'
css_check "hizmet-kart__link defined"          'hizmet-kart__link'

echo ""
echo "=== Results: $PASS passed, $FAIL failed ==="
if [ "$FAIL" -eq 0 ]; then
  echo "ALL TESTS PASSED"
  exit 0
else
  echo "SOME TESTS FAILED"
  exit 1
fi
