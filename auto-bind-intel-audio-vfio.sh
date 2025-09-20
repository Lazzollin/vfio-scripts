#!/bin/bash
set -e

# Find PCI address for Intel HD Audio controller
AUDIO_PCI=$(lspci -Dnnp | awk '/Audio device.*Intel/ {print $1}' | head -n1)
if [[ -z "$AUDIO_PCI" ]]; then
    echo "No Intel HD Audio controller found."
    exit 1
fi
echo "Intel HD Audio controller found at $AUDIO_PCI"

# Find IOMMU group
GROUP=$(dirname "$(readlink -f /sys/bus/pci/devices/0000:$AUDIO_PCI/iommu_group)") | awk -F'/' '{print $NF}')
echo "IOMMU group for $AUDIO_PCI: $GROUP"

# Bind all devices in the group to vfio-pci
for devpath in /sys/kernel/iommu_groups/$GROUP/devices/*; do
    DEV=$(basename $devpath)
    PCIID=$(cat $devpath/vendor | sed 's/^0x//')" "$(cat $devpath/device | sed 's/^0x//')
    echo "Binding $DEV [$PCIID] to vfio-pci"
    echo $PCIID | sudo tee /sys/bus/pci/drivers/vfio-pci/new_id
    if [ -e $devpath/driver/unbind ]; then
        echo $DEV | sudo tee $devpath/driver/unbind
    fi
    echo $DEV | sudo tee /sys/bus/pci/drivers/vfio-pci/bind
done

echo "Done! To verify, run: lspci -nnk | grep -A 3 \"$AUDIO_PCI\""
