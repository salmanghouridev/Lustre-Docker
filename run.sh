#!/bin/bash

echo "=== Starting Lustre Development Environment ==="
echo "Entering interactive container shell... Type 'exit' to leave."
echo "Inside the container, you can run 'lv6', 'kind2', or 'z3'."
echo "=================================================="

# Run the container interactively and clean it up on exit
docker compose run --rm lustre-env
