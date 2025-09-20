#!/bin/bash
set -e

# Intel USB 3.0 xHCI Controller (adjust PCI address if needed)
USB_PCI="00:14.0"

echo "Unbinding USB controller $USB_PCI from its current driver..."
if [ -e /sys/bus/pci/devices/0000:$USB_PCI/driver/unbind ]; then
    echo 0000:$USB_PCI | sudo tee /sys/bus/pci/devices/0000:$USB_PCI/driver/unbind
    echo "Done."
else
    echo "Device $USB_PCI is not bound to any driver."
fi