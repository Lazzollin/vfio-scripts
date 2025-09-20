#!/bin/bash
set -e

# Intel Audio Controller
INTEL_AUDIO_PCI="00:1f.3"
INTEL_AUDIO_ID="8086 a171"

echo "Loading vfio-pci kernel module..."
sudo modprobe vfio-pci

echo "Binding Intel audio $INTEL_AUDIO_PCI ($INTEL_AUDIO_ID) to vfio-pci..."
echo $INTEL_AUDIO_ID | sudo tee /sys/bus/pci/drivers/vfio-pci/new_id
echo 0000:$INTEL_AUDIO_PCI | sudo tee /sys/bus/pci/devices/0000:$INTEL_AUDIO_PCI/driver/unbind
echo 0000:$INTEL_AUDIO_PCI | sudo tee /sys/bus/pci/drivers/vfio-pci/bind

echo "Done! To verify, run:"
echo "  lspci -nnk | grep -A 3 '$INTEL_AUDIO_PCI'"