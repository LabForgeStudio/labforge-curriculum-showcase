#!/bin/bash
# Lab 01: Test Solution & Validation Script
# Purpose: Remediate broken permissions and validate correct configuration
# Exit Code: 0 = Success, Non-zero = Failure

# DO NOT use set -e - we handle errors explicitly for validation

echo "=== Lab 01 Solution Validation ==="

# Validation counters
TESTS_PASSED=0
TESTS_FAILED=0

# Helper function for test assertions
assert_test() {
    local test_name="$1"
    local command="$2"

    if eval "$command" >/dev/null 2>&1; then
        echo "[✓] PASS: $test_name"
        TESTS_PASSED=$((TESTS_PASSED + 1))
    else
        echo "[✗] FAIL: $test_name"
        TESTS_FAILED=$((TESTS_FAILED + 1))
    fi
}

# Run a command AS appuser. Permission tests must never run as root, because
# root bypasses the permission bits the test is trying to prove.
as_appuser() {
    su -c "$1" appuser
}

# --- REMEDIATION PHASE ---
echo ""
echo "=== Remediation Phase: Applying Correct Configuration ==="

# Fix 1: Make run.sh executable
chmod 755 /opt/secure_app/run.sh
echo "[Remediation] Set run.sh permissions to 755"

# Fix 2: Change ownership of run.sh to appuser:appteam
chown appuser:appteam /opt/secure_app/run.sh
echo "[Remediation] Changed run.sh ownership to appuser:appteam"

# Fix 3: Change ownership of data directory
chown appuser:appteam /opt/secure_app/data
echo "[Remediation] Changed data directory ownership to appuser:appteam"

# Fix 4: Set data directory to 2775 - group write plus setgid so files created
# by any appteam member inherit the appteam group
chmod 2775 /opt/secure_app/data
echo "[Remediation] Set data directory permissions to 2775 (setgid)"

# Fix 5: Shared log drop - group-writable, no world access, sticky bit set so
# members cannot delete each other's logs
chown root:appteam /opt/secure_app/logs
chmod 1770 /opt/secure_app/logs
echo "[Remediation] Set logs directory to root:appteam 1770 (sticky)"

# Fix 6: Ensure parent directory is traversable by the appteam group
chown root:appteam /opt/secure_app
chmod 750 /opt/secure_app
echo "[Remediation] Set parent directory to root:appteam 750"

echo ""
echo "=== Validation Phase: Testing Configuration ==="

# --- VALIDATION TESTS ---

# Test 1: Verify run.sh is executable by owner
assert_test "run.sh has execute permission" \
    "test -x /opt/secure_app/run.sh"

# Test 2: Verify run.sh ownership
RUN_SH_OWNER=$(stat -c '%U' /opt/secure_app/run.sh)
assert_test "run.sh owned by appuser" \
    "test '$RUN_SH_OWNER' = 'appuser'"

# Test 3: Verify run.sh group ownership
RUN_SH_GROUP=$(stat -c '%G' /opt/secure_app/run.sh)
assert_test "run.sh group is appteam" \
    "test '$RUN_SH_GROUP' = 'appteam'"

# Test 4: Verify run.sh permissions (755)
RUN_SH_PERMS=$(stat -c '%a' /opt/secure_app/run.sh)
assert_test "run.sh has 755 permissions" \
    "test '$RUN_SH_PERMS' = '755'"

# Test 5: Verify data directory ownership
DATA_OWNER=$(stat -c '%U' /opt/secure_app/data)
assert_test "data directory owned by appuser" \
    "test '$DATA_OWNER' = 'appuser'"

# Test 6: Verify data directory group ownership
DATA_GROUP=$(stat -c '%G' /opt/secure_app/data)
assert_test "data directory group is appteam" \
    "test '$DATA_GROUP' = 'appteam'"

# Test 7: Verify data directory permissions (2775 - setgid + group write)
DATA_PERMS=$(stat -c '%a' /opt/secure_app/data)
assert_test "data directory has 2775 permissions (setgid)" \
    "test '$DATA_PERMS' = '2775'"

# Test 8: data directory is writable BY APPUSER (not by root)
assert_test "data directory is writable by appuser" \
    "as_appuser 'test -w /opt/secure_app/data'"

# Test 9: parent directory is traversable BY APPUSER (not by root)
assert_test "parent directory is traversable by appuser" \
    "as_appuser 'test -x /opt/secure_app'"

# Test 10: logs directory ownership and sticky bit
LOGS_PERMS=$(stat -c '%a' /opt/secure_app/logs)
LOGS_GROUP=$(stat -c '%G' /opt/secure_app/logs)
assert_test "logs directory has sticky bit and 1770 permissions" \
    "test '$LOGS_PERMS' = '1770'"
assert_test "logs directory group is appteam" \
    "test '$LOGS_GROUP' = 'appteam'"

# Test 11: Security check - nothing world-writable except legitimately sticky dirs
WORLD_WRITABLE=$(find /opt/secure_app -perm -002 ! -perm -1000 2>/dev/null | wc -l)
assert_test "no world-writable files or directories remain" \
    "test $WORLD_WRITABLE -eq 0"

# --- FUNCTIONAL TESTS ---
echo ""
echo "=== Functional Test: Application Execution ==="

# Test 12: Can appuser execute the script?
# Use su instead of sudo so the suite runs on a bare container too.
if as_appuser '/opt/secure_app/run.sh' >/tmp/app_output.log 2>&1; then
    echo "[✓] PASS: appuser can execute run.sh"
    TESTS_PASSED=$((TESTS_PASSED + 1))
else
    echo "[✗] FAIL: appuser cannot execute run.sh"
    echo "     Error output:"
    head -5 /tmp/app_output.log
    TESTS_FAILED=$((TESTS_FAILED + 1))
    exit 1
fi

# Test 13: Was log file created?
assert_test "startup.log created successfully" \
    "test -f /opt/secure_app/data/startup.log"

# Test 14: setgid actually works - a file appuser creates in data/ must
# inherit the appteam group, not appuser's primary group.
as_appuser 'touch /opt/secure_app/data/setgid_probe.tmp' >/dev/null 2>&1
PROBE_GROUP=$(stat -c '%G' /opt/secure_app/data/setgid_probe.tmp 2>/dev/null || echo missing)
rm -f /opt/secure_app/data/setgid_probe.tmp
assert_test "setgid causes new files in data/ to inherit appteam group" \
    "test '$PROBE_GROUP' = 'appteam'"

# Test 15: appteam members can write to the shared log drop
assert_test "appuser can write to logs directory" \
    "as_appuser 'touch /opt/secure_app/logs/write_probe.tmp'"
rm -f /opt/secure_app/logs/write_probe.tmp

# Test 16: sticky bit actually works - appuser must NOT be able to delete
# the root-owned audit log even though the directory is group-writable.
if as_appuser 'rm -f /opt/secure_app/logs/audit.log' >/dev/null 2>&1 \
   && [ ! -f /opt/secure_app/logs/audit.log ]; then
    echo "[✗] FAIL: sticky bit not enforced - appuser deleted root-owned audit.log"
    TESTS_FAILED=$((TESTS_FAILED + 1))
else
    echo "[✓] PASS: sticky bit prevents appuser from deleting root-owned audit.log"
    TESTS_PASSED=$((TESTS_PASSED + 1))
fi

# Test 17: users outside appteam get no access at all
if ! id -u outsider >/dev/null 2>&1; then
    useradd -r -s /bin/bash -m outsider >/dev/null 2>&1
fi
assert_test "non-appteam user cannot traverse /opt/secure_app" \
    "! su -c 'test -x /opt/secure_app' outsider"

# --- FINAL REPORT ---
echo ""
echo "=== Validation Summary ==="
echo "Tests Passed: $TESTS_PASSED"
echo "Tests Failed: $TESTS_FAILED"

if [ $TESTS_FAILED -eq 0 ]; then
    echo ""
    echo "=== ✓ ALL TESTS PASSED ==="
    echo "Lab 01 solution is correct and complete."
    exit 0
else
    echo ""
    echo "=== ✗ VALIDATION FAILED ==="
    echo "Some tests did not pass. Review configuration."
    exit 1
fi
