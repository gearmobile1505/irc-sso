# How to Link Existing Google Workspace Domain for SSO

## Overview
This guide walks you through linking your existing Google Workspace domain to enable Single Sign-On (SSO) capabilities.

## Prerequisites
- Google Workspace admin account access
- Domain ownership verification
- Super Admin privileges in Google Workspace

## Method 1: Google Cloud Identity (Free Tier - Recommended)

### Step 1: Access Google Cloud Identity
1. Go to [cloud.google.com/identity](https://cloud.google.com/identity)
2. Click **"Get started for free"**
3. Sign in with your Google Workspace admin account

### Step 2: Link Your Existing Domain
1. **Select "I already have a Google Account for my organization"**
2. **Enter your existing Google Workspace domain** (e.g., `yournonprofit.org`)
3. **Verify domain ownership**:
   - Google will detect your existing Workspace setup
   - Confirm you're the domain administrator
   - Accept the terms of service

### Step 3: Enable Cloud Identity Features
1. **Navigate to Cloud Identity Console**:
   - Go to [admin.google.com](https://admin.google.com)
   - You'll see new "Cloud Identity" features appear
2. **Access Enhanced SSO Options**:
   - Go to **Security** → **Authentication** → **SSO with third-party IdP**
   - New SAML app options will be available

### Step 4: Configure SSO Applications
1. **In Cloud Identity Console**:
   - Go to **Apps** → **SAML apps**
   - Click **"Add app"** → **"Add custom SAML app"**
2. **Choose from pre-configured apps** or create custom configurations

## Method 2: Direct Google Workspace SSO Configuration

### Step 1: Access Google Admin Console
1. Go to [admin.google.com](https://admin.google.com)
2. Sign in with your super admin account
3. Ensure you have the highest privileges

### Step 2: Enable SSO Features
1. **Navigate to Security Settings**:
   ```
   Security → Authentication → SSO with third-party IdP
   ```
2. **Enable SSO Options**:
   - Toggle "Allow users to sign in with SSO"
   - Configure identity provider settings

### Step 3: Configure OAuth Applications
1. **Go to API Permissions**:
   ```
   Security → API Permissions → Domain-wide Delegation
   ```
2. **Enable OAuth Applications**:
   - Allow third-party applications to authenticate users
   - Set domain restrictions

## Method 3: Google Cloud Console Integration

### Step 1: Create/Link Google Cloud Project
1. **Go to Google Cloud Console**:
   - Visit [console.cloud.google.com](https://console.cloud.google.com)
   - Sign in with your Workspace admin account

2. **Create or Select Project**:
   - Click **"Select a project"** → **"New Project"**
   - Name it something like `nonprofit-sso-project`
   - Set organization to your Workspace domain

### Step 2: Enable Identity APIs
1. **Navigate to APIs & Services**:
   ```
   APIs & Services → Library
   ```
2. **Enable Required APIs**:
   - Search for "Google Identity"
   - Enable **"Cloud Identity API"**
   - Enable **"Admin SDK API"**
   - Enable **"OAuth2 API"**

### Step 3: Create OAuth 2.0 Credentials
1. **Go to Credentials**:
   ```
   APIs & Services → Credentials
   ```
2. **Create OAuth Client ID**:
   - Click **"Create Credentials"** → **"OAuth client ID"**
   - Application type: **"Web application"**
   - Name: `Nonprofit SSO Client`
   - Authorized domains: Add your nonprofit domain

## Verification Steps

### Test Domain Linking
```bash
# Check if domain is properly linked
curl -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
     "https://admin.googleapis.com/admin/directory/v1/customer/my_customer"
```

### Verify SSO Capabilities
1. **Test OAuth Flow**:
   - Try signing into a test application
   - Verify domain restrictions work
   - Check user information is correctly passed

2. **Test SAML Integration**:
   - Configure a test SAML application
   - Verify metadata exchange
   - Test user authentication flow

## Common Configuration Examples

### OAuth 2.0 Client Configuration
```json
{
  "client_id": "123456789-abcdef.apps.googleusercontent.com",
  "client_secret": "your-client-secret",
  "hosted_domain": "yournonprofit.org",
  "scope": "openid email profile",
  "redirect_uris": [
    "https://yourapp.com/auth/google/callback"
  ]
}
```

### SAML Configuration
```xml
<saml:EntityDescriptor entityID="https://accounts.google.com/o/saml2?idpid=YOUR_IDP_ID">
  <saml:IDPSSODescriptor>
    <saml:SingleSignOnService 
      Binding="urn:oasis:names:tc:SAML:2.0:bindings:HTTP-Redirect"
      Location="https://accounts.google.com/o/saml2/idp?idpid=YOUR_IDP_ID"/>
  </saml:IDPSSODescriptor>
</saml:EntityDescriptor>
```

## Troubleshooting

### Domain Not Recognized
- **Issue**: Google doesn't recognize your domain
- **Solution**: Verify domain ownership in Google Search Console first

### Missing Admin Privileges
- **Issue**: Can't access Cloud Identity features
- **Solution**: Ensure you're signed in as Super Admin, not just Admin

### API Access Denied
- **Issue**: Can't enable APIs or create credentials
- **Solution**: Check organization policies and billing account setup

## Next Steps After Linking

1. **Configure Applications**:
   - Use the generated OAuth credentials
   - Set up SAML applications as needed
   - Test authentication flows

2. **Security Configuration**:
   - Enable 2FA requirements
   - Set session policies
   - Configure device management

3. **User Training**:
   - Document new SSO procedures
   - Train users on new login flows
   - Provide troubleshooting guides

## Support Resources
- [Google Workspace Admin Help](https://support.google.com/a)
- [Cloud Identity Documentation](https://cloud.google.com/identity/docs)
- [OAuth 2.0 Guide](https://developers.google.com/identity/protocols/oauth2)
