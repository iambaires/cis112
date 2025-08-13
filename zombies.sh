#!/bin/bash

# Trap Ctrl+C or script termination to clean up stress processes
cleanup() {
    echo "Terminating stress processes..."
    kill $STRESS_PID1 $STRESS_PID2 2>/dev/null
    exit
}
trap cleanup SIGINT SIGTERM

# Start first stress process (112 MiB)
stress --vm 1 --vm-bytes 112M --vm-keep &
STRESS_PID1=$!

# Start second stress process (112 MiB)
stress --vm 1 --vm-bytes 112M --vm-keep &
STRESS_PID2=$!

echo "Started stress processes with PIDs: $STRESS_PID1 and $STRESS_PID2"
echo "Press Ctrl+C to stop..."

# Wait for processes so script doesn't exit immediately
wait
