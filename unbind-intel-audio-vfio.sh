#!/bin/bash
set -e

# Intel Audio Controller (adjust PCI address if needed)
INTEL_AUDIO_PCI="00:1f.3"

echo "Unbinding Intel audio $INTEL_AUDIO_PCI from its current driver..."
if [ -e /sys/bus/pci/devices/0000:$INTEL_AUDIO_PCI/driver/unbind ]; then
    echo 0000:$INTEL_AUDIO_PCI | sudo tee /sys/bus/pci/devices/0000:$INTEL_AUDIO_PCI/driver/unbind
    echo "Done."
else
    echo "Device $INTEL_AUDIO_PCI is not bound to any driver."
fi