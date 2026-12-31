#!/usr/bin/env bash

# Device hardware ids
HW_IDS=(
	"2e8a:0005" # Servo 2040
	"0079:181c" # RF-N64 controller
)

for HW_ID in "${HW_IDS[@]}"; do

	printf "Attaching ($HW_ID) to WSL...\n"

	if usbipd.exe attach --wsl --hardware-id "$HW_ID"; then
		printf "\tSuccess! Device attached.\n"
	else
		printf "\tFailed. Ensure device is plugged in and bound to Windows.\n"
	fi
done
