#!/usr/bin/env bash
# test.sh — Verifies project scaffolding for US-001
set -e

PASS=0
FAIL=0

check_file() {
  if [ -e "$1" ]; then
    echo "  OK  $1"
    PASS=$((PASS+1))
  else
    echo "  MISSING: $1"
    FAIL=$((FAIL+1))
  fi
}

check_grep() {
  local file="$1"
  local pattern="$2"
  local label="$3"
  if grep -qF -- "$pattern" "$file" 2>/dev/null; then
    echo "  OK  $label"
    PASS=$((PASS+1))
  else
    echo "  NOT FOUND: $label"
    FAIL=$((FAIL+1))
  fi
}

echo "=== US-001: Project Scaffolding Tests ==="

check_file "assets/css"
check_file "assets/js"
check_file "assets/images"
check_file "assets/css/styles.css"
check_file "assets/js/nav.js"
check_file "nav-template.html"

check_grep "assets/css/styles.css" "--color-primary" "--color-primary defined"
check_grep "assets/css/styles.css" "--color-primary-light" "--color-primary-light defined"
check_grep "assets/css/styles.css" "--color-primary-dark" "--color-primary-dark defined"
check_grep "assets/css/styles.css" "--color-white" "--color-white defined"
check_grep "assets/css/styles.css" "--color-bg" "--color-bg defined"
check_grep "assets/css/styles.css" "--color-text" "--color-text defined"
check_grep "assets/css/styles.css" "--color-text-muted" "--color-text-muted defined"
check_grep "assets/css/styles.css" "--font-main" "--font-main defined"

check_grep "assets/css/styles.css" ".container" ".container class"
check_grep "assets/css/styles.css" ".section" ".section class"
check_grep "assets/css/styles.css" ".btn-primary" ".btn-primary class"
check_grep "assets/css/styles.css" ".btn-secondary" ".btn-secondary class"
check_grep "assets/css/styles.css" ".card" ".card class"

check_grep "assets/css/styles.css" "max-width: 768px" "@media 768px breakpoint"
check_grep "assets/css/styles.css" "max-width: 480px" "@media 480px breakpoint"

check_grep "assets/js/nav.js" "nav-open" "nav-open toggle in nav.js"

if node --check assets/js/nav.js 2>&1; then
  echo "  OK  nav.js passes node --check"
  PASS=$((PASS+1))
else
  echo "  FAIL  nav.js has syntax errors"
  FAIL=$((FAIL+1))
fi

echo "Passed: $PASS  Failed: $FAIL"

if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
echo "All tests passed!"
