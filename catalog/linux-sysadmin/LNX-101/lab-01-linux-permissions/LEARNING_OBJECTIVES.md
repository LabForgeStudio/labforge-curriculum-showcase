# Lab 01: Linux Permissions & Access Control
## Learning Objectives & Pedagogical Alignment

### Target Certifications
- **CompTIA Linux+ (XK0-005)**: Domain 2.0 Security (Objective 2.3 - File and directory permissions)
- **CompTIA A+ Core 2 (220-1102)**: Domain 2.0 Security (Objective 2.6 - Access control models)

---

## Learning Objectives (Bloom's Taxonomy Progression)

### 1. Remember (Knowledge)
**Objective:** Students will identify permission notation formats and ownership components.
- Recognize numeric (octal) permission notation (e.g., 755, 644)
- Recognize symbolic permission notation (e.g., rwxr-xr-x)
- Identify file ownership triplet: owner, group, others

### 2. Understand (Comprehension)
**Objective:** Students will explain permission inheritance and special bits.
- Interpret ls -la output for permission analysis
- Explain the relationship between numeric and symbolic notation
- Describe sticky bit, setuid, and setgid functionality

### 3. Apply (Application)
**Objective:** Students will configure file permissions and ownership using CLI tools.
- Execute `chmod` with numeric and symbolic syntax
- Execute `chown` and `chgrp` to modify ownership
- Apply appropriate permissions for application security contexts

### 4. Analyze (Analysis)
**Objective:** Students will diagnose permission-related access control failures.
- Compare intended vs. actual permission states
- Troubleshoot "Permission denied" errors in application execution
- Evaluate security implications of overly permissive settings (777)

---

## Scenario Narrative

**Setting:** Junior Linux Administrator - First Day Support Ticket

**Situation:**  
The development team deployed a new application (`/opt/secure_app/run.sh`) to the production server last night. This morning, the application service account (`appuser`) cannot execute the startup script. Initial investigation shows:

- The deployment script ran with root privileges
- Permissions were not explicitly set during deployment
- The application group (`appteam`) needs read/write access to `/opt/secure_app/data/`
- Other users should have no access to the application directory

**Student Role:**  
You are the on-call Linux administrator. Your task is to:

1. Diagnose the current permission state
2. Correct ownership and permissions to restore functionality
3. Apply security best practices for shared application directories

**Success Criteria:**
- `appuser` can execute `/opt/secure_app/run.sh`
- `appteam` group members can read/write to `/opt/secure_app/data/`
- Non-privileged users cannot access `/opt/secure_app/`
- No files have world-writable permissions (security violation)

---

## Expected Time Investment
- **Student Completion Time:** 45 minutes
- **Instructor Review Time:** 10 minutes (with rubric)

---

## Key Misconceptions to Address
1. **"777 fixes everything"** — Students often default to overly permissive settings. Lab emphasizes minimum-necessary permissions.
2. **Ownership ≠ Permissions** — Students confuse `chown` (who) with `chmod` (what). Lab requires both for solution.
3. **Symbolic vs. Numeric** — Students may struggle with conversion. Lab provides practice with both formats.

---

## Assessment Alignment
- **Formative:** Checkpoint questions after each permission modification
- **Summative:** Automated validation via `test_solution.sh`
- **Rubric:** 4-tier grading (Beginning → Advanced) based on command syntax accuracy, security awareness, and troubleshooting methodology
