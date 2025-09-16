# Nginx Proxy Manager Configuration

## Initial Setup

1. **Access Nginx Proxy Manager**
   - URL: http://localhost:81
   - Default email: admin@example.com
   - Default password: changeme
   - **Change these credentials immediately!**

2. **Create SSL Certificates**
   - Go to "SSL Certificates" → "Add SSL Certificate"
   - Choose "Let's Encrypt" for automatic SSL
   - Add your domains (keycloak.looksocial.work, vaultwarden3.looksocial.work)

## Proxy Host Configuration

### Keycloak Proxy Host
- Domain Names: `keycloak.looksocial.work`
- Scheme: `http`
- Forward Hostname/IP: `keycloak`
- Forward Port: `8080`
- SSL Certificate: Select your Let's Encrypt certificate
- Force SSL: `On`
- HTTP/2 Support: `On`

### Vaultwarden with OAuth2 Proxy
- Domain Names: `vaultwarden3.looksocial.work`
- Scheme: `http`
- Forward Hostname/IP: `oauth2-proxy`
- Forward Port: `4180`
- SSL Certificate: Select your Let's Encrypt certificate
- Force SSL: `On`
- HTTP/2 Support: `On`

## Advanced Configuration

### Custom Nginx Config for Vaultwarden
Add to the "Advanced" tab of vaultwarden proxy host:

```nginx
# WebSocket support for Vaultwarden
location /notifications/hub {
    proxy_pass http://vaultwarden:3012;
    proxy_set_header Upgrade $http_upgrade;
    proxy_set_header Connection "upgrade";
}

location /notifications/hub/negotiate {
    proxy_pass http://vaultwarden:80;
}

# Security headers
add_header X-Frame-Options DENY;
add_header X-Content-Type-Options nosniff;
add_header X-XSS-Protection "1; mode=block";
add_header Strict-Transport-Security "max-age=63072000; includeSubDomains; preload";
```

## DNS Configuration

Ensure your DNS points to your server's IP:
- `keycloak.looksocial.work` → Your server IP
- `vaultwarden3.looksocial.work` → Your server IP

## Testing

1. Access https://keycloak.looksocial.work - should show Keycloak
2. Access https://vaultwarden3.looksocial.work - should redirect to Keycloak login