# LabForge Studio — Turnkey Linux SysAdmin, Enterprise Networking & Cyber Defense Labs

**Production-ready, containerized hands-on labs with automated grading and native Canvas LMS (`.imscc`) packaging.**

Built for **Community College IT Programs**, **High School Computer Science (CSTA)**, **Certification Bootcamps**, and **MSP Tier-1 Technician Onboarding**.

🌐 **Browse the Full 60-Lab Catalog & Bundles:** [labforgestudio.com](https://labforgestudio.com)

---

## Why LabForge Studio?

Setting up, resetting, and grading hands-on technical labs eats up hours of instructor and engineering time every week. LabForge eliminates infrastructure overhead with deterministic, self-contained lab modules:

- **Zero Infrastructure Drift:** Every lab spins up cleanly via automated bash setup scripts and containerized or VM environments—no broken VMs or shared-lab collisions.
- **Automated Grading Harnesses:** Built-in verification scripts validate student configurations, permissions, services, and network states automatically.
- **LMS-Ready Packaging:** Includes native `.imscc` Common Cartridge packages for one-click import into **Canvas**, **Blackboard**, **Moodle**, and **Schoology**.
- **Certification-Aligned:** Mapped directly to **CompTIA** (A+, Network+, Security+, Linux+), **Cisco CCNA**, and **CSTA** K–12 Computer Science standards.

---

## Free Sample Lab (Try Before You Buy)

Test our lab architecture, student documentation, LMS cartridge, and automated grading scripts directly in your own environment or LMS:

| Lab ID | Module Title | Domain | Included Artifacts |
| :--- | :--- | :--- | :--- |
| **`LNX-101-01`** | Multi-User Collaboration & SGID | CompTIA Linux+ / RHCSA | [`labforge-sample-lnx-101.tar.gz`](labforge-sample-lnx-101.tar.gz), [`lnx-101-sample.imscc`](lnx-101-sample.imscc), [`samples/lnx-101-lab-01/`](samples/lnx-101-lab-01/) |

### Sandbox Base VM (Optional)

Spin up the preconfigured Ubuntu 24.04 LTS Sandbox Base VM in any hypervisor (KVM/QEMU, Proxmox VE, VirtualBox, VMware, or bare-metal) before running labs or quick tests:

- **Prebuilt Images (`v1.0.0-sandbox-base`):** [Download `.qcow2` (781 MB) & `.img.gz` (743 MB)](https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/tag/v1.0.0-sandbox-base)
- **Setup & Snapshot Reset Guide:** [`docs/sandbox-base-vm.md`](docs/sandbox-base-vm.md)

### Quickstart: Running the Sample Lab Locally

1. **Clone this showcase repository and extract the sample archive:**
   ```bash
   git clone [https://github.com/LabForgeStudio/labforge-curriculum-showcase.git](https://github.com/LabForgeStudio/labforge-curriculum-showcase.git)
   cd labforge-curriculum-showcase
   tar -xzf labforge-sample-lnx-101.tar.gz
   ```
2. **Initialize the broken lab state:**
   ```bash
   sudo ./setup.sh
   ```
3. **Complete the exercises** in `student_handout.md`.
4. **Run the automated grader** to verify completion:
   ```bash
   sudo ./test_solution.sh
   ```

---

## Complete Curriculum Bundles

Unlock the full library of **60 turnkey lab modules** across Linux SysAdmin, Enterprise Networking, and Cyber Defense at **[labforgestudio.com](https://labforgestudio.com)**:

- **Single Course Pack ($79):** Complete 10-lab curriculum for one full semester course.
- **Multi-Track Bundle ($149):** 20-lab curriculum coverage across two core technical tracks or MSP Tier-1 technician onboarding.
- **Foundation Collection ($299):** Full 60-lab institutional library across Linux SysAdmin, Enterprise Networking, and Cyber Defense.

---

## What's Inside Every Lab Module?

Each of the 60 modules follows a standardized, predictable directory structure:

```text
MODULE-ID/
├── README.md              # Instructor overview, learning objectives & prerequisites
├── student_handout.md     # Step-by-step lab scenario and tasks (no spoon-feeding)
├── setup.sh               # Idempotent environment provisioning script
├── test_solution.sh       # Automated verification & scoring script
└── export/
    ├── instructor_key.pdf # Reference solution & grading guide
    ├── rubric.pdf         # Competency assessment rubric
    └── student_handout.pdf# Printable student lab guide
```

*(Each module also ships with a pre-built `.imscc` Common Cartridge for direct LMS import.)*

---

## Licensing & Institutional Use

- **Free Showcase Sample:** The sample lab and `.imscc` cartridge in this repository are free to evaluate, run locally, and import into your LMS for classroom or internal team testing.
- **Commercial & Institutional Bundles:** Full catalog bundles include unlimited student/technician seat usage within your school, training organization, or MSP.

Questions about custom LMS integrations, bulk institutional licensing, or MSP onboarding tracks? Visit **[labforgestudio.com](https://labforgestudio.com)**.
