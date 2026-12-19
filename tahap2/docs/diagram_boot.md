# Diagram Alur Boot

## Tahap 1: Nexus OS (live ISO)
mermaid
flowchart TD
  A["Firmware BIOS atau UEFI"] --> B["Bootloader ISO: ISOLINUX (BIOS) atau GRUB (UEFI)"]
  B --> C["Kernel Linux + initrd casper"]
  C --> D["Mount squashfs live + overlay"]
  D --> E["systemd (PID 1)"]
  E --> F["Layanan sistem, termasuk mosquitto"]
  F --> G["LightDM"]
  G --> H["Desktop XFCE Nexus OS"]

Catatan: layar boot live masih berlogo Xubuntu karena initrd berasal dari ISO induk.

## Tahap 1: Nexus OS (setelah terinstal di disk)
mermaid
flowchart TD
  A["Firmware BIOS atau UEFI"] --> B["GRUB dari disk"]
  B --> C["Kernel Linux + initramfs"]
  C --> D["Mount root filesystem disk"]
  D --> E["systemd (PID 1)"]
  E --> F["Plymouth boot splash Nexus"]
  E --> G["Layanan sistem, termasuk mosquitto"]
  G --> H["LightDM dengan logo Nexus"]
  H --> I["Desktop XFCE Nexus OS"]


## Tahap 2: IoT Gateway (Buildroot di QEMU)
mermaid
flowchart TD
  A["QEMU (SeaBIOS) memuat kernel langsung lewat opsi -kernel"] --> B["Kernel bzImage + patch syscall get_ctxsw"]
  B --> C["Mount rootfs.ext2 lewat virtio-blk, root=/dev/vda"]
  C --> D["systemd (PID 1)"]
  D --> E["systemd-networkd: DHCP pada ens3"]
  D --> F["mosquitto.service, port 1883"]
  F --> G["sensor-sim.service"]
  D --> H["serial-getty pada ttyS0"]
  H --> I["Login prompt dengan banner token 002"]

