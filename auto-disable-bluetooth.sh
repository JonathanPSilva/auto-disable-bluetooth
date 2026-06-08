#!/bin/bash

# Time to wait (in seconds) before turning off Bluetooth if disconnected
TIMEOUT=300
# Counter for how long we've been disconnected
COUNT=0

while true; do
  # Check if Bluetooth is powered on
  if bluetoothctl show | grep -q "Powered: yes"; then
    # Check if any devices are currently connected

    if bluetoothctl info | grep -q "Connected: yes"; then
      # Device is connected, reset the counter
      COUNT=0
    else
      # No device connected, increment the counter
      COUNT=$((COUNT + 10))

      # If the timeout is reached, turn off Bluetooth
      if [ $COUNT -ge $TIMEOUT ]; then
        echo "No devices connected for ${TIMEOUT}s. Disabling Bluetooth."
        bluetoothctl power off
        COUNT=0
      fi
    fi
  else
    # Bluetooth is already off, reset the counter
    COUNT=0
  fi
  # Check every 10 seconds
  sleep 10
done