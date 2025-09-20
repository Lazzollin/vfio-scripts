#!/bin/bash

sudo -v

echo "Restoring original kernelstub configuration..."
if [ -f /etc/kernelstub/configuration.bak ]; then
    sudo cp /etc/kernelstub/configuration.bak /etc/kernelstub/configuration
    sudo kernelstub -v
else
    echo "Backup not found. You may need to restore kernelstub manually."
fi

echo "Removing blacklists..."
sudo rm -f /etc/modprobe.d/blacklist-vgpu.conf

echo "Updating initramfs..."
sudo update-initramfs -u

echo "Done. Reboot your system to restore host GPU drivers."
