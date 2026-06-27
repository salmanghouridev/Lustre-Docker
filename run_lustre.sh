#!/bin/bash
# run_lustre.sh - Compile and run Lustre files in a single command.

if [ "$#" -lt 1 ]; then
    echo "Usage: $0 <file.lus> [optional simulation inputs]"
    echo "Example: $0 tutorial/q1_standard.lus"
    exit 1
fi

LUS_FILE="$1"
shift # Shift arguments to allow passing remaining options to the binary

if [ ! -f "$LUS_FILE" ]; then
    echo "Error: File '$LUS_FILE' not found."
    exit 1
fi

# Automatically find the first node name in the Lustre file
NODE_NAME=$(grep -oE "node [a-zA-Z0-9_]+" "$LUS_FILE" | head -n 1 | awk '{print $2}')

if [ -z "$NODE_NAME" ]; then
    echo "Error: No Lustre 'node' declaration found in '$LUS_FILE'."
    exit 1
fi

echo "=== Step 1: Compiling Lustre to C & Binary (Node: $NODE_NAME) ==="
lv6 "$LUS_FILE" -node "$NODE_NAME" -2c -cc

if [ ! -f "${NODE_NAME}.exec" ]; then
    echo "Error: Lustre compiler failed to build the binary."
    exit 1
fi

echo "=== Step 2: Running Simulation ==="
# Run the simulation binary, forwarding any input arguments
if [ "$#" -eq 0 ]; then
    echo "Running simulation. Input booleans ('0' for false, '1' for true) followed by Enter."
    echo "Press Ctrl+C or Ctrl+D to exit."
    ./"${NODE_NAME}.exec"
else
    ./"${NODE_NAME}.exec" "$@"
fi

# Clean up generated compile files to keep the workspace clean
rm -f "${NODE_NAME}.exec" "${NODE_NAME}.sh" "${NODE_NAME}_"* "lustre_consts"* "lustre_types.h"
