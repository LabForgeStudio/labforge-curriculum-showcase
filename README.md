# LabForge Studio — Turn-Key Vocational IT & Cybersecurity Labs

Auto-graded, reproducible hands-on Linux, Networking, and Cyber Defense lab modules packaged for **Canvas, Blackboard, Moodle (.imscc)** and standalone Linux/Docker environments.

## Free Sample Module: LNX-101 Lab 01 — Multi-User Collaboration & SGID
* **Standalone Archive:** [labforge-sample-lnx-101.tar.gz](./labforge-sample-lnx-101.tar.gz)
* **Unpacked Preview:** [samples/lnx-101-lab-01/](./samples/lnx-101-lab-01/)

## Quick Test (Linux / Docker)
1. Extract: tar -xzf labforge-sample-lnx-101.tar.gz
2. Provision broken state: sudo ./setup.sh
3. Complete tasks in student_handout.md
4. Run automated grader: sudo ./test_solution.sh

## Quick Test (Proxmox VE Sandbox VM)

Prefer a snapshot-ready Ubuntu 24.04 LTS virtual machine over Docker?

* **Prebuilt Image (`v1.0.0-sandbox-base`):** [Download `labforge-sandbox-ubuntu-2404-base.qcow2`](https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/latest)
* **Setup & Snapshot Reset Guide:** [docs/sandbox-base-vm.md](docs/sandbox-base-vm.md)

## Full Course Catalog
* **NET-101:** Enterprise IPv4/IPv6 Routing & Switching (10 Labs)
* **NET-201:** Advanced Network Services (10 Labs)
* **SEC-101:** System Hardening & Host Defense (10 Labs)
* **SEC-201:** Incident Response & Threat Hunting (10 Labs)
* **LNX-101:** Linux System Administration & Multi-User Operations

Browse individual lab modules ($9) or institutional course tracks at **[labforgestudio.com](https://labforgestudio.com)**.
