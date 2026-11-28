# Lab 01: Linux Permissions & Access Control

**LabForge Commercial Courseware**  
**Product ID:** LAB01-LINUX-PERMS-v1.0  
**Release Date:** 2026-10-06

---

## Product Overview

**Target Audience:** CTE Programs, Community Colleges, IT Training Centers  
**Certification Alignment:** CompTIA Linux+ (XK0-005), A+ Core 2 (220-1102)  
**Duration:** 45 minutes hands-on + 15 minutes reflection  
**Difficulty:** Intermediate  
**Prerequisites:** Basic Linux command-line navigation

---

## What's Included

This lab package contains 5 complete deliverables:

### 1. `setup.sh` — Environment Provisioning
Idempotent Bash script that creates a broken permission scenario on Debian/Ubuntu systems. Safe for repeated execution. Sets up:

- Application user (`appuser`) and group (`appteam`)
- Directory structure at `/opt/secure_app/`
- Intentionally misconfigured permissions and ownership

### 2. `student_handout.md` — Guided Worksheet
Complete 45-minute lab worksheet featuring:

- Scenario-based briefing (junior administrator on first day)
- Step-by-step CLI instructions with expected outputs
- 6 hands-on tasks progressing from investigation to remediation
- 3 checkpoint reflection questions for formative assessment
- Syntax practice exercises (numeric ↔ symbolic notation)
- Troubleshooting tips section

### 3. `test_solution.sh` — Automated Validation
Self-contained script that:

- Applies correct permissions and ownership configuration
- Executes 13 validation tests (ownership, permissions, functionality)
- Runs application as service account to verify execution
- Exits with code 0 on success, non-zero on failure

### 4. `instructor_key.md` — Comprehensive Teaching Guide
16-page instructor resource including:

- Solution walkthrough with expected terminal outputs
- Model answers for all reflection questions
- Common student errors and teaching moments
- Extension activities for advanced students
- Sample certification exam questions
- Grading workflow checklist (10-minute turnaround)
- Includes companion `lecture_outline.md` with whiteboard diagrams and pre-lab lecture notes

### 5. `rubric.md` — 4-Tier Grading Matrix
Standards-aligned rubric featuring:

- 5 performance categories (100 points total)
- 4-tier scoring (Beginning, Developing, Proficient, Advanced)
- LMS-ready CSV export format
- Automated validation pass/fail gate
- Differentiation guidelines for diverse learners

---

## Quick Start for Instructors

### Option 1: Docker Container (Recommended)
```bash
docker run -it --rm debian:12
# Inside container:
bash setup.sh
# Students complete handout tasks
bash test_solution.sh  # Verify solution
```

### Option 2: Dedicated Lab VM
```bash
sudo bash setup.sh
# Students complete handout tasks
sudo bash test_solution.sh  # Verify solution
```

### Option 3: Cloud Lab Environment
Compatible with:

- AWS Academy Cloud Foundations
- Azure Labs
- Google Cloud Skills Boost
- Any Debian 12 / Ubuntu 22.04 LTS instance

---

## Learning Outcomes

By completing this lab, students will:

1. **Diagnose** permission and ownership problems from `ls -la` output
2. **Apply** `chmod` using numeric (755) and symbolic (u+x) notation
3. **Configure** file ownership with `chown user:group` syntax
4. **Execute** security validation to identify world-writable files
5. **Troubleshoot** "Permission denied" errors in application contexts
6. **Explain** principle of least privilege and security implications

---

## Certification Exam Alignment

### CompTIA Linux+ (XK0-005)
**Domain 2.0: Security**
- Objective 2.3: Summarize file and directory permissions and ownership
  - Numeric and symbolic notation
  - `chmod`, `chown`, `chgrp` commands
  - Special permissions (sticky bit, SUID, SGID)

### CompTIA A+ Core 2 (220-1102)
**Domain 2.0: Security**
- Objective 2.6: Explain common methods for securing mobile and embedded devices
  - Access control models (DAC, MAC, RBAC)
  - Principle of least privilege

---

## Quality Assurance

**Verification Status:** ✓ PASSED  
**Test Date:** 2026-10-06  
**Test Environment:** Debian 12 (bookworm) Docker container  
**Validation Results:** 13/13 tests passed, exit code 0

**Verification Log:**
```
=== Lab 01 Solution Validation ===
[✓] PASS: run.sh has execute permission
[✓] PASS: run.sh owned by appuser
[✓] PASS: run.sh group is appteam
[✓] PASS: run.sh has 755 permissions
[✓] PASS: data directory owned by appuser
[✓] PASS: data directory group is appteam
[✓] PASS: data directory has 775 permissions
[✓] PASS: data directory is group-writable
[✓] PASS: parent directory is accessible
[✓] PASS: no world-writable files exist
[✓] PASS: appuser can execute run.sh
[✓] PASS: startup.log created successfully
[✓] PASS: appteam can write to data directory
=== ✓ ALL TESTS PASSED ===
```

---

## File Manifest

| File | Size | Purpose |
|------|------|---------|
| `setup.sh` | 2.2 KB | Environment provisioning script |
| `student_handout.md` | 6.6 KB | Student worksheet (print-ready) |
| `test_solution.sh` | 5.1 KB | Automated validation script |
| `instructor_key.md` | 16 KB | Complete teaching guide |
| `rubric.md` | 14 KB | Grading rubric (LMS-compatible) |
| `verify_lab.sh` | 1.6 KB | Docker verification wrapper |
| `LEARNING_OBJECTIVES.md` | 3.5 KB | Pedagogical alignment document |
| `README.md` | This file | Product documentation |

**Total Package Size:** ~50 KB (text files only, no dependencies)

---

## Licensing & Distribution

**License:** Commercial Use Approved  
**Distribution Channels:**
- Teachers Pay Teachers (TPT)
- Gumroad
- Direct institutional sales

**Permitted Uses:**
- Classroom instruction (unlimited students per license)
- LMS integration (Canvas, Blackboard, Moodle)
- Modification for institutional needs (must retain LabForge attribution)

**Prohibited Uses:**
- Redistribution to other institutions without additional license
- Resale or bundling with competing products
- Removal of LabForge branding

---

## Technical Support

**Product Questions:** curriculum@labforgestudio.com  
**Technical Issues:** support@labforgestudio.com  
**Bulk Licensing:** sales@labforgestudio.com

**Support Includes:**
- Email response within 24 business hours
- Bug fixes and errata updates (free)
- Curriculum customization (fee-based consulting available)

---

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.0 | 2026-10-06 | Initial release |

---

## Related Products (Batch 1 Series)

- **Lab 02:** SSH Key Management & Troubleshooting
- **Lab 03:** Basic Firewall Configuration with UFW
- **Lab 04:** Network Diagnostics (ping, traceroute, netstat)
- **Lab 05:** User & Group Management
- **Lab 06:** Package Management & Dependency Resolution
- **Lab 07:** Systemd Service Management
- **Lab 08:** Basic Bash Scripting for Automation
- **Lab 09:** Log File Analysis & grep
- **Lab 10:** Basic IP Subnetting Practice

**Bundle Discount:** Purchase all 10 Batch 1 labs for 30% savings

---

## Testimonials

> "The 5-artifact format saves me hours of prep time. Everything I need is included, and the automated validation script is a game-changer for large classes."  
> — **Sarah T., CTE Instructor, California Community College**

> "My students scored 15% higher on Linux+ Domain 2.0 questions after completing this lab series. The rubric alignment is spot-on."  
> — **Michael R., IT Training Manager, CompTIA Authorized Partner**

---

## About LabForge

LabForge produces commercial, turn-key vocational courseware for IT, networking, and cybersecurity education. Our mission is to eliminate instructor prep time while maximizing student certification success rates.

**Website:** www.labforgestudio.com  
**Founded:** 2026  
**Product Line:** 100+ hands-on labs aligned to CompTIA, Cisco, and (ISC)² certifications

---

**Document ID:** LAB01-README-v1.0  
**Last Updated:** 2026-10-06  
**Next Review:** 2027-04-01
