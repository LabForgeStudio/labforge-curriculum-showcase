# LabForge Sandbox Base VM Guide (Proxmox VE)

Template: `labforge-sandbox-ubuntu-2404-base` (Ubuntu 24.04 LTS, 2 vCPU, 4 GB RAM, 20 GB disk, user `student` / `labforge`).

## Option A: Import Prebuilt Image
```bash
cd /var/lib/vz/template/iso
wget https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/download/v1.0.0-sandbox-base/labforge-sandbox-ubuntu-2404-base.qcow2
wget https://github.com/LabForgeStudio/labforge-curriculum-showcase/releases/download/v1.0.0-sandbox-base/labforge-sandbox-ubuntu-2404-base.qcow2.sha256
sha256sum -c labforge-sandbox-ubuntu-2404-base.qcow2.sha256
qm create 9000 --name labforge-sandbox-ubuntu-2404-base --memory 4096 --cores 2 --net0 virtio,bridge=vmbr0 --scsihw virtio-scsi-single
qm set 9000 --scsi0 local-lvm:0,import-from=/var/lib/vz/template/iso/labforge-sandbox-ubuntu-2404-base.qcow2,discard=on,iothread=1 --ide2 local-lvm:cloudinit --boot order=scsi0 --serial0 socket --vga serial0 --agent enabled=1
qm resize 9000 scsi0 20G && qm template 9000
rm -f /var/lib/vz/template/iso/labforge-sandbox-ubuntu-2404-base.qcow2*
```

## Option B: Build from Scratch
```bash
sudo ./scripts/build-sandbox-base.sh 9000 local-lvm vmbr0
```

## Clone, Snapshot & Reset Between Labs
```bash
qm clone 9000 9101 --name labforge-sandbox-01
qm set 9101 --ipconfig0 ip=dhcp --sshkeys ~/.ssh/authorized_keys
qm start 9101
qm snapshot 9101 clean-baseline
# Reset between labs:
qm rollback 9101 clean-baseline && qm start 9101
```
