# LabForge Sandbox Base VM Guide

Preconfigured **Ubuntu 24.04 LTS** virtual machine image (`2 vCPU`, `4 GB RAM`, `20 GB disk`, credentials `student` / `labforge`) with core `LNX`, `NET`, and `SEC` lab packages and QEMU Guest Agent preinstalled.

## 1. Download Your Hypervisor's Prebuilt Image

Download the native disk format for your lab environment directly from the [`v1.0.0-sandbox-base` release](https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/tag/v1.0.0-sandbox-base)—no `qemu-img` conversion required:

| Platform / Hypervisor | Image File | Checksum File |
| :--- | :--- | :--- |
| **KVM / QEMU / Proxmox VE** | [`labforge-sandbox-ubuntu-2404-base.qcow2`](https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/download/v1.0.0-sandbox-base/labforge-sandbox-ubuntu-2404-base.qcow2) | [`.qcow2.sha256`](https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/download/v1.0.0-sandbox-base/labforge-sandbox-ubuntu-2404-base.qcow2.sha256) |
| **VMware Workstation / Fusion / ESXi** | [`labforge-sandbox-ubuntu-2404-base.vmdk`](https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/download/v1.0.0-sandbox-base/labforge-sandbox-ubuntu-2404-base.vmdk) | [`.vmdk.sha256`](https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/download/v1.0.0-sandbox-base/labforge-sandbox-ubuntu-2404-base.vmdk.sha256) |
| **Oracle VirtualBox** | [`labforge-sandbox-ubuntu-2404-base.vdi.gz`](https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/download/v1.0.0-sandbox-base/labforge-sandbox-ubuntu-2404-base.vdi.gz) *(extract `.vdi`)* | [`.vdi.gz.sha256`](https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/download/v1.0.0-sandbox-base/labforge-sandbox-ubuntu-2404-base.vdi.gz.sha256) |
| **Microsoft Hyper-V** | [`labforge-sandbox-ubuntu-2404-base.vhdx.gz`](https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/download/v1.0.0-sandbox-base/labforge-sandbox-ubuntu-2404-base.vhdx.gz) *(extract `.vhdx`)* | [`.vhdx.gz.sha256`](https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/download/v1.0.0-sandbox-base/labforge-sandbox-ubuntu-2404-base.vhdx.gz.sha256) |
| **Raw Disk / Bare-Metal Imaging** | [`labforge-sandbox-ubuntu-2404-base.img.gz`](https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/download/v1.0.0-sandbox-base/labforge-sandbox-ubuntu-2404-base.img.gz) | [`.img.gz.sha256`](https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/download/v1.0.0-sandbox-base/labforge-sandbox-ubuntu-2404-base.img.gz.sha256) |

Verify integrity after download (`sha256sum -c <file>.sha256` on Linux/macOS, or `Get-FileHash <file> -Algorithm SHA256` in Windows PowerShell).

## 2. Import into Your Hypervisor

Configure the VM with **2 vCPUs**, **4 GB RAM**, **NAT or Bridged networking**, and **BIOS or UEFI** boot:

* **KVM / QEMU (`virt-manager` / `libvirt`):** Create a new VM using **Import existing disk image**, select `labforge-sandbox-ubuntu-2404-base.qcow2`, and use `virtio` disk & NIC.
* **VMware Workstation / Fusion / ESXi:** Create a custom **Ubuntu 64-bit** VM, select **Use an existing virtual disk**, and attach `labforge-sandbox-ubuntu-2404-base.vmdk` (choose *Keep Existing Format* if prompted).
* **Oracle VirtualBox:** Decompress `labforge-sandbox-ubuntu-2404-base.vdi.gz` (`gunzip` or 7-Zip), click **New**, select **Ubuntu (64-bit)**, choose **Use an Existing Virtual Hard Disk File**, and attach `labforge-sandbox-ubuntu-2404-base.vdi`.
* **Microsoft Hyper-V:** Decompress `labforge-sandbox-ubuntu-2404-base.vhdx.gz` (`gunzip` or 7-Zip), create a **Generation 1 or 2** VM, select **Use an existing virtual hard disk**, and attach `labforge-sandbox-ubuntu-2404-base.vhdx`.
* **Proxmox VE:** Import `labforge-sandbox-ubuntu-2404-base.qcow2` (`qm importdisk <vmid> labforge-sandbox-ubuntu-2404-base.qcow2 <storage>`), attach it as `scsi0` (`virtio-scsi-pci`), and convert to a template.

## 3. Snapshot & Reset Between Labs

1. Boot the imported VM once, verify login (`student` / `labforge`), and optionally add your SSH public key to `~/.ssh/authorized_keys`.
2. Take a baseline snapshot named **`clean-baseline`** in your hypervisor before starting a lab.
3. After completing or testing a lab, revert the VM to **`clean-baseline`** to restore a fresh environment in seconds.
