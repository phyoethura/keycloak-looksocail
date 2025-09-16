# Keycloak + OAuth + Vaultwarden + Nginx Proxy Local Setup

This setup provides a complete local environment with:
- **Keycloak**: Identity Provider (IdP) for authentication
- **OAuth2 Proxy**: OAuth2 authentication proxy
- **Vaultwarden**: Password manager (Bitwarden-compatible server)
- **Nginx Proxy Manager**: Reverse proxy with SSL support
- **PostgreSQL**: Database for Keycloak

## Quick Start

1. **Run setup script**:
   ```bash
   ./setup.sh
   ```

2. **Start all services**:
   ```bash
   docker compose up -d
   ```

3. **Check status**:
   ```bash
   docker compose ps
   ```

## Configuration Steps

### 1. Configure Nginx Proxy Manager
- Access: http://localhost:81
- Default login: admin@example.com / changeme
- Follow `nginx-proxy-config.md` for detailed setup

### 2. Configure Keycloak OAuth
- Access: http://localhost:8080
- Login: admin / adminpassword
- Follow `keycloak-config.md` for OAuth client setup

### 3. Update DNS/Hosts
Add to `/etc/hosts` for local testing:
```
127.0.0.1 keycloak.looksocial.work
127.0.0.1 vaultwarden3.looksocial.work
```

## Service URLs

- **Nginx Proxy Manager**: http://localhost:81
- **Keycloak Admin**: http://localhost:8080
- **Keycloak (via proxy)**: https://keycloak.looksocial.work
- **Vaultwarden (via OAuth)**: https://vaultwarden3.looksocial.work
- **OAuth2 Proxy**: http://localhost:4180

## Environment Variables

Key variables in `.env`:
- `KEYCLOAK_ADMIN_PASSWORD`: Keycloak admin password
- `VAULTWARDEN_ADMIN_TOKEN`: Vaultwarden admin access token
- `OAUTH2_PROXY_CLIENT_SECRET`: OAuth client secret from Keycloak
- `DOMAIN`: Base domain for services

## Data Persistence

All data is stored in local directories:
- `./keycloak/data/`: Keycloak configuration
- `./keycloak/db-data/`: PostgreSQL database
- `./vaultwarden/data/`: Vaultwarden vault data
- `./nginx-proxy-manager/data/`: Nginx Proxy Manager config
- `./nginx/certs/`: SSL certificates

## Commands

```bash
# Start services
docker compose up -d

# Stop services
docker compose down

# View logs
docker compose logs -f [service-name]

# Rebuild and start
docker compose up -d --build

# Remove all data (WARNING: Destructive)
docker compose down -v
sudo rm -rf keycloak/db-data vaultwarden/data nginx-proxy-manager/data
```

## Troubleshooting

1. **Services not starting**: Check `docker compose logs`
2. **SSL issues**: Ensure DNS points to your server
3. **OAuth not working**: Verify client secret and redirect URIs
4. **Permission issues**: Run setup.sh again

## Security Notes

- Change default passwords immediately
- Use strong secrets in production
- Keep containers updated
- Monitor logs for suspicious activity