#!/bin/bash
# Lab 01: Linux Permissions & Access Control - Setup Script
# Purpose: Provision broken permission state for student troubleshooting
# Target: Debian 12 / Ubuntu 22.04 LTS
# Idempotency: Safe for repeated execution (converges to the same broken baseline)

set -e  # Exit on error

echo "=== Lab 01 Setup: Provisioning Broken Permissions State ==="

# 0. Tooling the student handout depends on.
# The handout drives every test through `sudo -u appuser`, so a bare Debian
# container must get sudo before the lab is usable.
if ! command -v sudo >/dev/null 2>&1; then
    echo "[ ] sudo not found — installing"
    export DEBIAN_FRONTEND=noninteractive
    if apt-get update -qq >/dev/null 2>&1 && apt-get install -y -qq sudo >/dev/null 2>&1; then
        echo "[✓] Installed sudo"
    else
        echo "[!] WARNING: could not install sudo (no network?)."
        echo "    Students must substitute: su -c '<command>' appuser"
    fi
else
    echo "[✓] sudo already present"
fi

# 1. Create application user and group (if not exists)
if ! id -u appuser >/dev/null 2>&1; then
    useradd -r -s /bin/bash -m appuser
    echo "[✓] Created appuser system account"
else
    echo "[✓] appuser already exists"
fi

if ! getent group appteam >/dev/null 2>&1; then
    groupadd appteam
    echo "[✓] Created appteam group"
else
    echo "[✓] appteam already exists"
fi

# Add appuser to appteam group
usermod -aG appteam appuser

# 2. Create application directory structure
mkdir -p /opt/secure_app/data
mkdir -p /opt/secure_app/logs

# 3. Create application executable
cat > /opt/secure_app/run.sh << 'EOF'
#!/bin/bash
# Secure App Startup Script
echo "=== Secure App Starting ==="
echo "User: $(whoami)"
echo "Groups: $(groups)"
echo "Timestamp: $(date)"

# Write to data directory (tests write permissions)
echo "Application started at $(date)" >> /opt/secure_app/data/startup.log

# Write to the shared log drop (tests sticky-bit directory access)
echo "run.sh invoked by $(whoami) at $(date)" >> "/opt/secure_app/logs/$(whoami).log"

echo "=== Secure App Running Successfully ==="
exit 0
EOF

# A root-owned log that must survive student/teammate cleanup once the
# sticky bit is set correctly. Used to prove sticky-bit semantics.
echo "retained audit record - do not delete" > /opt/secure_app/logs/audit.log
chown root:root /opt/secure_app/logs/audit.log
chmod 644 /opt/secure_app/logs/audit.log

# 4. INTENTIONALLY BROKEN STATE - Students must fix these
# Problem 1: Executable owned by root, but appuser needs to run it
chown root:root /opt/secure_app/run.sh

# Problem 2: Executable has no execute permission
chmod 644 /opt/secure_app/run.sh

# Problem 3: Data directory owned by root; appteam needs write access, and new
# files must inherit the appteam group (missing setgid bit)
chown root:root /opt/secure_app/data
chmod 755 /opt/secure_app/data

# Problem 4: Shared log drop was "fixed" by a previous admin with chmod 777 -
# world-writable and missing the sticky bit, so any user can delete any
# teammate's logs. This is the security defect students must correct.
chown root:root /opt/secure_app/logs
chmod 777 /opt/secure_app/logs

# Problem 5: Parent directory has restrictive permissions
chown root:root /opt/secure_app
chmod 750 /opt/secure_app

# 5. Create verification marker
touch /opt/secure_app/.lab_setup_complete

echo ""
echo "=== Setup Complete ==="
echo "Broken State Summary:"
echo "  - /opt/secure_app/run.sh: Owned by root, not executable (644)"
echo "  - /opt/secure_app/data:   Owned by root, appteam cannot write, no setgid"
echo "  - /opt/secure_app/logs:   World-writable 777, sticky bit missing"
echo "  - /opt/secure_app:        Restrictive parent permissions (750)"
echo ""
echo "Student Task: Restore functionality for appuser/appteam"
echo "=== End Setup ==="
