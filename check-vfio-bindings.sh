#!/bin/bash
set -e

# Color codes
GREEN="\033[32m"
RED="\033[31m"
RESET="\033[0m"

# Intel USB 3.0 xHCI Controller
USB_PCI="00:14.0"
echo -n "Checking binding for USB controller $USB_PCI ... "
USB_DRIVER=$(lspci -nnk -s $USB_PCI | awk '/Kernel driver in use:/ {print $5}')
if [[ "$USB_DRIVER" == "vfio-pci" ]]; then
    echo -e "${GREEN}[ OK ]${RESET}"
else
    echo -e "${RED}[ NOT VFIO! ]${RESET}"
fi

# Intel Audio Controller
INTEL_AUDIO_PCI="00:1f.3"
echo -n "Checking binding for Intel audio $INTEL_AUDIO_PCI ... "
AUDIO_DRIVER=$(lspci -nnk -s $INTEL_AUDIO_PCI | awk '/Kernel driver in use:/ {print $5}')
if [[ "$AUDIO_DRIVER" == "vfio-pci" ]]; then
    echo -e "${GREEN}[ OK ]${RESET}"
else
    echo -e "${RED}[ NOT VFIO! ]${RESET}"
fi

