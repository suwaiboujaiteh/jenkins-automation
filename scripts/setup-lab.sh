#!/bin/bash

set -euo pipefail

CONTAINER_NAME="jenkins-lab"
IMAGE="ubuntu:24.04"
HOST_PORT=8080
CONTAINER_PORT=8080

echo "Checking Docker installation..."

if ! command -v docker > /dev/null 2>&1; then
    echo "ERROR: Docker is not installed." >&2
    exit 1
fi

echo "Checking Docker Engine..."

if ! docker info > /dev/null 2>&1; then
    echo "ERROR: Docker Engine is not available." >&2
    exit 1
fi

echo "Checking for existing container..."

if docker container inspect "$CONTAINER_NAME" > /dev/null 2>&1; then

    STATUS=$(docker container inspect \
        --format '{{.State.Status}}' "$CONTAINER_NAME")

    if [[ "$STATUS" == "running" ]]; then
        echo "Container is already running."
    elif [[ "$STATUS" == "exited" || "$STATUS" == "created" ]]; then
        echo "Starting existing container..."
        docker start "$CONTAINER_NAME"
    else
        echo "ERROR: Unexpected container state: $STATUS" >&2
        exit 1
    fi

else

    echo "Creating Ubuntu container..."

    docker run -d \
        --name "$CONTAINER_NAME" \
        -p "127.0.0.1:${HOST_PORT}:${CONTAINER_PORT}" \
        "$IMAGE" sleep infinity

fi

echo "Verifying container status..."

RUNNING=$(docker container inspect \
    --format '{{.State.Running}}' "$CONTAINER_NAME")

if [[ "$RUNNING" != "true" ]]; then
    echo "ERROR: Container is not running." >&2
    exit 1
fi

echo "Ubuntu lab environment is ready."

MSYS_NO_PATHCONV=1 docker ps \
    --filter "name=^/${CONTAINER_NAME}$"