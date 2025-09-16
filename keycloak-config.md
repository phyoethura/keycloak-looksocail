# Keycloak OAuth Configuration

## Initial Setup

1. **Access Keycloak Admin Console**
   - URL: http://localhost:8080
   - Username: admin
   - Password: adminpassword

2. **Create a Realm (Optional)**
   - Click "Create Realm" or use the default "master" realm
   - Name: `vaultwarden-realm` (if creating new)

3. **Create OAuth Client for Vaultwarden**
   - Go to "Clients" → "Create client"
   - Client ID: `vaultwarden`
   - Client Type: `OpenID Connect`
   - Client authentication: `On`
   - Standard flow: `Enabled`
   - Direct access grants: `Enabled`

4. **Configure Client Settings**
   - Valid redirect URIs: `http://localhost:4180/oauth2/callback`
   - Web origins: `http://localhost:4180`
   - Post logout redirect URIs: `http://localhost:4180`

5. **Get Client Secret**
   - Go to "Credentials" tab
   - Copy the "Client secret" value
   - Update `.env` file with this secret

## User Management

1. **Create Users**
   - Go to "Users" → "Add user"
   - Set username, email, first name, last name
   - Go to "Credentials" tab
   - Set password (temporary: off)

2. **Assign Roles** (if using custom realm)
   - Create roles as needed
   - Assign roles to users

## Testing OAuth Flow

1. Access: http://localhost:4180
2. Should redirect to Keycloak login
3. Login with Keycloak credentials
4. Should redirect back to Vaultwarden

## Troubleshooting

- Check Keycloak logs: `docker logs keycloak`
- Check OAuth2 Proxy logs: `docker logs oauth2-proxy`
- Verify redirect URIs match exactly
- Ensure client secret is correct in .env file