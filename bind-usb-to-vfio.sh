#!/bin/bash
set -e

# Intel USB 3.0 xHCI Controller
USB_PCI="00:14.0"
USB_ID="8086 a12f"

echo "Loading vfio-pci kernel module..."
sudo modprobe vfio-pci

echo "Binding Intel USB controller $USB_PCI ($USB_ID) to vfio-pci..."
echo $USB_ID | sudo tee /sys/bus/pci/drivers/vfio-pci/new_id
echo 0000:$USB_PCI | sudo tee /sys/bus/pci/devices/0000:$USB_PCI/driver/unbind
echo 0000:$USB_PCI | sudo tee /sys/bus/pci/drivers/vfio-pci/bind

echo "Done! To verify, run:"
echo "  lspci -nnk | grep -A 3 '$USB_PCI'"
