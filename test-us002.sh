#!/usr/bin/env bash
# test-us002.sh — Acceptance tests for US-002: index.html Hero section

PASS=0
FAIL=0
ERRORS=()

check() {
  local desc="$1"
  local result="$2"
  if [ "$result" = "0" ]; then
    echo "  ✅ $desc"
    PASS=$((PASS + 1))
  else
    echo "  ❌ $desc"
    ERRORS+=("$desc")
    FAIL=$((FAIL + 1))
  fi
}

echo ""
echo "========================================="
echo "  US-002: index.html Hero Section Tests  "
echo "========================================="
echo ""

REPO="/Users/ataknkcyn/Desktop/veteriner-sitesi"
INDEX="$REPO/index.html"

# AC1: index.html exists
[ -f "$INDEX" ]; check "AC1: index.html exists" $?

# AC2: contains <nav> and <footer>
{ grep -q "<nav" "$INDEX" && grep -q "<footer" "$INDEX"; }; check "AC2: index.html has <nav> and <footer>" $?

# AC3: .hero class section exists
grep -q 'class="hero"' "$INDEX"; check "AC3: .hero section exists" $?

# AC4: Hero has <h1>
grep -q "<h1>" "$INDEX"; check "AC4: Hero has <h1> tag" $?

# AC5: btn-primary and btn-secondary exist
{ grep -q 'btn-primary' "$INDEX" && grep -q 'btn-secondary' "$INDEX"; }; check "AC5: btn-primary and btn-secondary present" $?

# AC6: styles.css has .hero rule
grep -q "\.hero" "$REPO/assets/css/styles.css"; check "AC6: styles.css contains .hero rule" $?

# AC7: nav.js included before </body>
python3 - <<'PYEOF'
import sys
with open("/Users/ataknkcyn/Desktop/veteriner-sitesi/index.html") as f:
    content = f.read()
nav_pos = content.find('nav.js')
body_close = content.rfind('</body>')
if nav_pos != -1 and body_close != -1 and nav_pos < body_close:
    sys.exit(0)
else:
    sys.exit(1)
PYEOF
check "AC7: nav.js included before </body>" $?

# AC8: Ana sayfa link has .active class
grep -qE 'href="index\.html"[^>]*class="active"|class="active"[^>]*href="index\.html"' "$INDEX"; check "AC8: index.html link has .active class" $?

# AC9: Hero content structure present
grep -q 'hero__content' "$INDEX"; check "AC9: hero__content structure present" $?

# AC10: Valid HTML structure
{ grep -q '<!DOCTYPE html>' "$INDEX" && grep -q '</html>' "$INDEX"; }; check "AC10: Valid HTML structure (DOCTYPE + closing html tag)" $?

echo ""
echo "========================================="
echo "  Results: $PASS passed, $FAIL failed    "
echo "========================================="

if [ ${#ERRORS[@]} -gt 0 ]; then
  echo ""
  echo "Failed tests:"
  for err in "${ERRORS[@]}"; do
    echo "  - $err"
  done
  echo ""
  exit 1
fi

echo ""
echo "All tests passed! ✅"
echo ""
exit 0
