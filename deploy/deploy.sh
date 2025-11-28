#!/usr/bin/env bash
set -e

# variables (optional override via env)
COMPOSE_FILE=docker-compose.yml
WORKDIR=/home/YOUR_VM_USER/crud-dd-task-mean-app   # change to actual path on VM

cd $WORKDIR

echo "Pulling latest images..."
docker compose pull

echo "Restarting services..."
docker compose up -d --remove-orphans

echo "Pruning dangling images..."
docker image prune -f

echo "Deployment finished."
