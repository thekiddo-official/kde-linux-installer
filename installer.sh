clear
bash <<'EOF'
set -e

while true; do
  read -r -p "How many GB should the virtual disk have? [100]: " SIZE </dev/tty
  SIZE=${SIZE:-100}

  if [[ "$SIZE" =~ ^[1-9][0-9]*$ ]]; then
    break
  fi

  echo "Invalid size. Please enter a positive integer."
done

echo "Virtual disk size: ${SIZE} GB"

sudo pacman -S --needed qemu-desktop qemu-ui-gtk \
  qemu-hw-display-virtio-vga-gl edk2-ovmf \
  virglrenderer mesa wget curl </dev/tty

mkdir -p "$HOME/VMs/KDE-Linux"
cd "$HOME/VMs/KDE-Linux"

BASE="https://kde-linux-images.s3.kde.org"

ISO=$(curl -fsSL "$BASE/?list-type=2&prefix=testing/" \
  | grep -oE 'testing/[^<"]+\.iso' \
  | sort -u | tail -n 1)

if [ -z "$ISO" ]; then
  echo "ERROR: KDE Linux ISO not found."
  exit 1
fi

echo "Downloading KDE Linux..."
wget -c "$BASE/$ISO" -O kde-linux.iso

DISK="disk-${SIZE}GB.qcow2"

if [ ! -f "$DISK" ]; then
  echo "Creating ${SIZE} GB virtual disk..."
  qemu-img create -f qcow2 "$DISK" "${SIZE}G"
fi

[ -f OVMF_VARS.fd ] || cp \
  /usr/share/edk2/x64/OVMF_VARS.4m.fd OVMF_VARS.fd

echo "Creating run.sh..."

cat > run.sh <<RUN
#!/bin/bash
set -e
cd "\$(dirname "\$0")"

DISK="$DISK"
RUN

cat >> run.sh <<'RUN'
BOOT="c"

if [[ "$1" == "--install" ]]; then
  BOOT="d"
fi

echo "Starting KDE Linux with 3D acceleration..."

exec qemu-system-x86_64 \
  -name "KDE Linux" \
  -machine q35 \
  -enable-kvm \
  -cpu host \
  -smp 6 \
  -m 8192 \
  -drive if=pflash,format=raw,readonly=on,file=/usr/share/edk2/x64/OVMF_CODE.4m.fd \
  -drive if=pflash,format=raw,file=OVMF_VARS.fd \
  -drive file="$DISK",format=qcow2,if=virtio \
  -cdrom kde-linux.iso \
  -boot order="$BOOT" \
  -device virtio-vga-gl,xres=1920,yres=1080 \
  -display gtk,gl=on,grab-on-hover=on \
  -device virtio-tablet-pci \
  -device qemu-xhci \
  -device usb-kbd \
  -device intel-hda \
  -device hda-duplex \
  -nic user,model=virtio-net-pci
RUN

chmod +x run.sh

echo "Setup completed successfully!"
echo "Launcher: $PWD/run.sh"

./run.sh --install
EOF
