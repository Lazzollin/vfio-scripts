#!/bin/bash

sudo -v

echo "Backing up current kernelstub configuration..."
sudo cp /etc/kernelstub/configuration /etc/kernelstub/configuration.bak

echo "Adding vfio-pci GPU IDs and kernel options..."
sudo kernelstub -a "vfio-pci.ids=10de:1c8d,10de:0fb9" --quiet

echo "Blacklisting host drivers..."
sudo tee /etc/modprobe.d/blacklist-vgpu.conf > /dev/null <<EOF
blacklist nouveau
blacklist nvidia
blacklist nvidiafb
blacklist snd_hda_intel
EOF

echo "Updating initramfs..."
sudo update-initramfs -u

echo "Done. Reboot your system to apply changes."
