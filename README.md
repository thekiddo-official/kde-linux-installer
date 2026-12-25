# KDE Linux — QEMU Installer

An automated installer and launcher for KDE Linux using QEMU, KVM and VirGL 3D acceleration on Arch Linux.

## Features

- Automatic KDE Linux ISO download.
- Custom virtual disk size.
- Hardware acceleration using KVM.
- VirGL 3D graphics acceleration.
- UEFI boot support.
- Automatic dependency installation.
- Persistent virtual storage.
- Automatic launcher generation.
- Audio and network support.

## System Requirements

- Arch Linux
- x86_64 processor
- Intel VT-x or AMD-V enabled
- OpenGL-compatible GPU
- 16 GB of RAM recommended
- Internet connection
- Available disk space

## Installation

1. Download the `install.sh` script.
2. Open a terminal in the download directory.
3. Make the installer executable:

```bash
chmod +x install.sh
```

4. Run the installer:

```bash
./install.sh
```

5. Enter your preferred virtual disk size when prompted:

```text
How many GB should the virtual disk have? [100]:
```

6. Wait for the dependencies and KDE Linux ISO to download.
7. Once the virtual machine starts, follow the KDE Linux installation wizard.

## Starting KDE Linux

After completing the installation, run:

```bash
~/VMs/KDE-Linux/run.sh
```

To boot from the installation ISO again, run:

```bash
~/VMs/KDE-Linux/run.sh --install
```

## Default Virtual Machine Configuration

| Component | Configuration |
|---|---|
| CPU | 6 cores |
| RAM | 8 GB |
| Storage | 100 GB by default |
| Disk format | QCOW2 |
| Graphics | VirtIO GPU + VirGL |
| Resolution | 1920 × 1080 |
| Firmware | UEFI |
| Acceleration | KVM |
| Network | VirtIO |
| Audio | Intel HDA |

## Installation Directory

```text
~/VMs/KDE-Linux/
├── kde-linux.iso
├── disk-100GB.qcow2
├── OVMF_VARS.fd
└── run.sh
```

The virtual disk filename depends on the selected storage size.

## Notes

- Virtual disks are dynamically allocated.
- Existing virtual disks are not overwritten.
- Graphics performance depends on the host GPU and drivers.
- The installer requires administrator privileges to install dependencies.
- The automatic ISO download has not been independently verified.
- KDE Linux must be installed manually through its graphical installer.

## Disclaimer

This is an unofficial community installer and is not affiliated with the KDE project.

## Credits

- KDE Linux
- QEMU
- KVM
- VirGL
- Arch Linux
