# LabForge Studio — Turn-Key Vocational IT & Cybersecurity Labs

Auto-graded, reproducible hands-on Linux, Networking, and Cyber Defense lab modules packaged for **Canvas, Blackboard, Moodle (.imscc)** and standalone Linux/Docker environments.

## Free Sample Module: LNX-101 Lab 01 — Multi-User Collaboration & SGID
* **Standalone Archive:** [labforge-sample-lnx-101.tar.gz](./labforge-sample-lnx-101.tar.gz)
* **Unpacked Preview:** [samples/lnx-101-lab-01/](./samples/lnx-101-lab-01/)

## Sandbox Base VM

Spin up the preconfigured Ubuntu 24.04 LTS Sandbox Base VM in any hypervisor (KVM/QEMU, Proxmox VE, VirtualBox, VMware, or bare-metal) before running labs or quick tests:

* **Prebuilt Images (`v1.0.0-sandbox-base`):** [Download `.qcow2` (781 MB) & `.img.gz` (743 MB)](https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/latest)
* **Setup & Snapshot Reset Guide:** [docs/sandbox-base-vm.md](docs/sandbox-base-vm.md)

## Quick Test (Linux / Docker)
1. Extract: tar -xzf labforge-sample-lnx-101.tar.gz
2. Provision broken state: sudo ./setup.sh
3. Complete tasks in student_handout.md
4. Run automated grader: sudo ./test_solution.sh