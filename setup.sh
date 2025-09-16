#!/bin/bash

# Setup script for Keycloak, OAuth, Vaultwarden, and Nginx Proxy
echo "Setting up local environment..."

# Create necessary directories
echo "Creating directories..."
mkdir -p keycloak/data keycloak/db-data
mkdir -p vaultwarden/data
mkdir -p nginx-proxy-manager/data
mkdir -p nginx/certs

# Set proper permissions
echo "Setting permissions..."
sudo chown -R 1000:1000 keycloak/data keycloak/db-data
sudo chown -R 1000:1000 vaultwarden/data
sudo chown -R 1000:1000 nginx-proxy-manager/data

# Create Docker network if it doesn't exist
echo "Creating Docker network..."
docker network create proxy-network 2>/dev/null || echo "Network already exists"

# Pull all images
echo "Pulling Docker images..."
docker compose pull

echo "Setup complete! You can now start the services with:"
echo "  docker compose up -d"
echo ""
echo "Access points:"
echo "  - Nginx Proxy Manager: http://localhost:81"
echo "  - Keycloak Admin: http://localhost:8080"
echo "  - OAuth2 Proxy: http://localhost:4180"
echo ""
echo "Default credentials:"
echo "  - Nginx Proxy Manager: admin@example.com / changeme"
echo "  - Keycloak Admin: admin / adminpassword"