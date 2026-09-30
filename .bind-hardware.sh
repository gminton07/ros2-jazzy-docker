#!/usr/bin/env bash

# Device hardware ids
HW_ID="2e8a:0005" # Servo 2040

echo "Attaching ($HW_ID) to WSL..."

usbipd.exe attach --wsl --hardware-id "$HW_ID"

# Check that command succeeded
if [ $? -eq 0 ]; then
	echo "Success! Device attached."
else
	echo "Failed. Ensure device is plugged in and bound to Windows."
fi
