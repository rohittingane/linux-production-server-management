#!/bin/bash

# Linux Production Server Project Setup

echo "Starting project setup..."

PROJECT_DIR="$HOME/linux-production-server-management"

mkdir -p "$PROJECT_DIR"/{architecture,configs/{nginx,ssh},scripts,application,monitoring,backup,troubleshooting,screenshots}

echo "Project structure created successfully!"

tree "$PROJECT_DIR"


