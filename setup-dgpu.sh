#!/bin/bash
# This script configures your system for NVIDIA GPU passthrough.

echo "Configuring kernel parameters for IOMMU..."
sudo kernelstub -a "intel_iommu=on iommu=pt"

echo "Installing required packages..."
sudo apt update
sudo apt install -y qemu-kvm libvirt-clients libvirt-daemon-system ovmf virt-manager

echo "Configuring VFIO..."
GPU_PCI="10de:1c8d"
AUDIO_PCI="10de:0fb9"
echo "options vfio-pci ids=${GPU_PCI},${AUDIO_PCI}" | sudo tee /etc/modprobe.d/vfio.conf
sudo update-initramfs -u

echo "Reboot your system to apply changes."
