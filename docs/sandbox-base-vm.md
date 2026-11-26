# LabForge Sandbox Base VM Guide

Preconfigured **Ubuntu 24.04 LTS** virtual machine image (`2 vCPU`, `4 GB RAM`, `20 GB disk`, credentials `student` / `labforge`) with core `LNX`, `NET`, and `SEC` lab packages and QEMU Guest Agent preinstalled.

## 1. Download & Verify Image Assets

Download either the **QCOW2** image (best for KVM/QEMU, Proxmox VE, or converting to VMDK/VDI/VHDX) or the **compressed raw IMG** (best for direct disk imaging or raw imports) from the [`v1.0.0-sandbox-base` release](https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/tag/v1.0.0-sandbox-base):

```bash
# Option A: QCOW2 (781 MB)
wget https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/download/v1.0.0-sandbox-base/labforge-sandbox-ubuntu-2404-base.qcow2
wget https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/download/v1.0.0-sandbox-base/labforge-sandbox-ubuntu-2404-base.qcow2.sha256
sha256sum -c labforge-sandbox-ubuntu-2404-base.qcow2.sha256

# Option B: Compressed Raw IMG (743 MB)
wget https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/download/v1.0.0-sandbox-base/labforge-sandbox-ubuntu-2404-base.img.gz
wget https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/download/v1.0.0-sandbox-base/labforge-sandbox-ubuntu-2404-base.img.gz.sha256
sha256sum -c labforge-sandbox-ubuntu-2404-base.img.gz.sha256
```

## 2. Import into Your Hypervisor

Configure the VM with **2 vCPUs**, **4 GB RAM**, **NAT or Bridged networking**, and **BIOS or UEFI** boot:

* **KVM / QEMU (`virt-manager` / `libvirt`):** Import `labforge-sandbox-ubuntu-2404-base.qcow2` directly as an existing disk image (`virtio` disk & NIC).
* **Oracle VirtualBox:** Convert `.qcow2` to `.vdi` (`qemu-img convert -f qcow2 -O vdi labforge-sandbox-ubuntu-2404-base.qcow2 labforge-sandbox-ubuntu-2404-base.vdi`), create a new **Ubuntu (64-bit)** VM, and attach the `.vdi` as the existing virtual hard disk.
* **VMware Workstation / Fusion / ESXi:** Convert `.qcow2` to `.vmdk` (`qemu-img convert -f qcow2 -O vmdk -o subformat=streamOptimized labforge-sandbox-ubuntu-2404-base.qcow2 labforge-sandbox-ubuntu-2404-base.vmdk`), create a custom **Ubuntu 64-bit** VM, and attach the existing `.vmdk`.
* **Microsoft Hyper-V:** Convert `.qcow2` to `.vhdx` (`qemu-img convert -f qcow2 -O vhdx labforge-sandbox-ubuntu-2404-base.qcow2 labforge-sandbox-ubuntu-2404-base.vhdx`), create a **Generation 1 or 2** VM, and attach the `.vhdx`.
* **Proxmox VE:** Import the `.qcow2` into your VM storage (`qm importdisk <vmid> labforge-sandbox-ubuntu-2404-base.qcow2 <storage>`), attach it as `scsi0` (`virtio-scsi-pci`), and convert to a template.

## 3. Snapshot & Reset Between Labs

1. Boot the imported VM once, verify login (`student` / `labforge`), and optionally add your SSH public key to `~/.ssh/authorized_keys`.
2. Take a baseline snapshot named **`clean-baseline`** in your hypervisor before starting a lab.
3. After completing or testing a lab, revert the VM to **`clean-baseline`** to restore a fresh environment in seconds.
