#!/bin/bash
# Lab Verification Script - Executes in Docker Container
# Usage: docker run --rm -v $(pwd):/lab debian:12 bash /lab/verify_lab.sh

set -e

echo "=== Lab 01 Verification Starting ==="
echo "Container: $(grep PRETTY_NAME /etc/os-release | cut -d= -f2)"
echo "Date: $(date)"
echo ""

# 1. Execute setup.sh
echo "[1/5] Running setup.sh..."
if bash /lab/setup.sh > /tmp/setup.log 2>&1; then
    echo "      ✓ Setup completed successfully"
else
    echo "      ✗ Setup failed"
    cat /tmp/setup.log
    exit 1
fi

# 2. Idempotency: a second run must also succeed and leave the same baseline
echo "[2/5] Re-running setup.sh (idempotency check)..."
BASELINE_BEFORE=$(stat -c '%n %U %G %a' /opt/secure_app /opt/secure_app/data \
                   /opt/secure_app/logs /opt/secure_app/run.sh)
if bash /lab/setup.sh > /tmp/setup2.log 2>&1; then
    BASELINE_AFTER=$(stat -c '%n %U %G %a' /opt/secure_app /opt/secure_app/data \
                      /opt/secure_app/logs /opt/secure_app/run.sh)
    if [[ "$BASELINE_BEFORE" == "$BASELINE_AFTER" ]]; then
        echo "      ✓ setup.sh is idempotent"
    else
        echo "      ✗ setup.sh is not idempotent - baseline drifted"
        diff <(echo "$BASELINE_BEFORE") <(echo "$BASELINE_AFTER") || true
        exit 1
    fi
else
    echo "      ✗ Second setup.sh run failed"
    cat /tmp/setup2.log
    exit 1
fi

# 3. Negative gate: the baseline must actually be broken.
# Without this, a no-op setup.sh would still let the suite pass.
echo "[3/5] Confirming baseline is genuinely broken..."
BROKEN_OK=1
if su -c '/opt/secure_app/run.sh' appuser >/dev/null 2>&1; then
    echo "      ✗ appuser can already run the app - nothing for students to fix"
    BROKEN_OK=0
fi
if su -c 'touch /opt/secure_app/data/premature.tmp' appuser >/dev/null 2>&1; then
    echo "      ✗ data/ is already writable by appuser - scenario not injected"
    rm -f /opt/secure_app/data/premature.tmp
    BROKEN_OK=0
fi
if [[ $(stat -c '%a' /opt/secure_app/logs) == 1* ]]; then
    echo "      ✗ logs/ already has the sticky bit - scenario not injected"
    BROKEN_OK=0
fi
if [[ $BROKEN_OK -eq 1 ]]; then
    echo "      ✓ Baseline is broken as designed (exec, write, and sticky all fail)"
else
    exit 1
fi

# 4. Execute test_solution.sh
echo "[4/5] Running test_solution.sh..."
if bash /lab/test_solution.sh > /tmp/test_solution.log 2>&1; then
    echo "      ✓ Test solution passed"
    tail -n 5 /tmp/test_solution.log
else
    echo "      ✗ Test solution failed"
    cat /tmp/test_solution.log
    exit 1
fi

# 5. Validate all 5 artifacts and PDF exports exist
echo "[5/5] Validating artifact completeness and PDF exports..."
REQUIRED_FILES=(
    "setup.sh"
    "student_handout.md"
    "test_solution.sh"
    "instructor_key.md"
    "rubric.md"
    "export/student_handout.pdf"
    "export/instructor_key.pdf"
    "export/rubric.pdf"
)
MISSING_FILES=()

for file in "${REQUIRED_FILES[@]}"; do
    if [[ ! -f "/lab/$file" ]]; then
        MISSING_FILES+=("$file")
        echo "      ✗ Missing: $file"
    else
        SIZE=$(stat -c%s "/lab/$file")
        echo "      ✓ Found: $file (${SIZE} bytes)"
    fi
done

if [ ${#MISSING_FILES[@]} -ne 0 ]; then
    echo ""
    echo "ERROR: Missing ${#MISSING_FILES[@]} required files"
    exit 1
fi

# Rubric/handout alignment: every skill graded must also be taught in the handout.
echo "      Checking rubric/handout skill alignment..."
ALIGN_OK=1
for term in sticky setgid chmod chown; do
    if grep -qi "$term" /lab/rubric.md && ! grep -qi "$term" /lab/student_handout.md; then
        echo "      ✗ '$term' is graded in rubric.md but absent from student_handout.md"
        ALIGN_OK=0
    fi
done
if [[ $ALIGN_OK -eq 1 ]]; then
    echo "      ✓ All graded skills appear in the student handout"
else
    exit 1
fi

echo ""
echo "=== Lab 01 Verification PASSED ==="
echo "All 5 artifacts present and functional"
echo "Exit Code: 0"
exit 0
