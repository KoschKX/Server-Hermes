#!/bin/bash

# hermes.sh - Helper script to run hermes commands inside the docker container

CONTAINER_NAME="hermes-agent"
HERMES_BIN="/home/hermes/.local/bin/hermes"

if [ $# -eq 0 ]; then
    echo "Usage: ./hermes.sh [command] [args...]"
    echo "Example: ./hermes.sh model list"
    exit 1
fi

docker exec -it "$CONTAINER_NAME" "$HERMES_BIN" "$@"
