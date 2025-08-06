# SSO Setup for inellasrestorationcenter.org

## ✅ Current Status: Domain Already Configured!

Your Google account shows: **"This account is managed by inellasrestorationcenter.org"**

This means your Google Workspace domain is already properly set up and ready for SSO integration.

## Quick SSO Setup Steps

### Step 1: Verify Your Admin Access
Since your account is managed by `inellasrestorationcenter.org`, check your admin level:

1. **Go to Google Admin Console**: [admin.google.com](https://admin.google.com)
2. **Sign in with your current account**
3. **Check if you can access admin features**

### Step 2: Enable Google Cloud Identity (Free Enhancement)
1. **Go to**: [cloud.google.com/identity](https://cloud.google.com/identity)
2. **Click "Get started for free"**
3. **Sign in with your `@inellasrestorationcenter.org` account**
4. **Select "I already have a Google Account for my organization"**
5. **Enter domain**: `inellasrestorationcenter.org`
6. **Google will recognize your existing setup automatically**

### Step 3: Access Enhanced SSO Features
After linking to Cloud Identity, you'll get:
- Enhanced SAML app gallery
- Better OAuth 2.0 controls
- Advanced security policies
- Free tier for up to 50 users

## Immediate Actions You Can Take

### Option A: Enable SSO for Popular Apps Right Now

**Slack Integration:**
1. In Slack Admin → Settings → Authentication
2. Enable "Sign in with Google"
3. Set domain restriction to: `inellasrestorationcenter.org`

**GitHub Integration:**
1. GitHub Organization → Settings → Authentication security
2. Enable SSO
3. Configure Google as identity provider

**Zoom Integration:**
1. Zoom Admin → Advanced → Authentication
2. Enable SSO
3. Use Google as identity provider

### Option B: Set Up Custom Application SSO

Your OAuth 2.0 configuration for `inellasrestorationcenter.org`:

```json
{
  "domain": "inellasrestorationcenter.org",
  "client_id": "YOUR-CLIENT-ID.apps.googleusercontent.com",
  "client_secret": "YOUR-CLIENT-SECRET",
  "hosted_domain": "inellasrestorationcenter.org",
  "scope": "openid email profile",
  "redirect_uris": [
    "https://yourapp.com/auth/google/callback"
  ]
}
```

## Create OAuth Credentials for Your Domain

### Step 1: Access Google Cloud Console
1. **Go to**: [console.cloud.google.com](https://console.cloud.google.com)
2. **Sign in with your `@inellasrestorationcenter.org` account**
3. **Create new project**: `inellasrestorationcenter-sso`

### Step 2: Enable APIs
1. **Go to**: APIs & Services → Library
2. **Enable these APIs**:
   - Cloud Identity API
   - Admin SDK API
   - OAuth2 API

### Step 3: Create OAuth Client
1. **Go to**: APIs & Services → Credentials
2. **Create Credentials** → OAuth client ID
3. **Application type**: Web application
4. **Name**: `Inellas Restoration Center SSO`
5. **Authorized domains**: `inellasrestorationcenter.org`

## Test Your SSO Setup

### Quick Test with a Simple App
Try enabling Google SSO on a service you already use:

1. **Identify an app your team uses** (Slack, Trello, GitHub, etc.)
2. **Go to that app's admin settings**
3. **Look for "Authentication" or "SSO" settings**
4. **Enable "Sign in with Google"**
5. **Set domain restriction to**: `inellasrestorationcenter.org`
6. **Test with your account first**

## What Your Users Will Experience

Once SSO is configured:

1. **User goes to an integrated app**
2. **Clicks "Sign in with Google"**
3. **Gets redirected to Google login**
4. **Signs in with their `@inellasrestorationcenter.org` email**
5. **Gets automatically logged into the app**

## Security Benefits You'll Get

- ✅ **Single password** for all applications
- ✅ **Centralized user management** in Google Admin
- ✅ **2FA enforcement** across all apps
- ✅ **Session management** and timeout controls
- ✅ **Audit logging** of all authentication events

## Next Steps

1. **Confirm your admin access level**
2. **Link to Google Cloud Identity** (free enhancement)
3. **Choose 2-3 apps to start with** for SSO integration
4. **Test with pilot users**
5. **Roll out to all team members**

Would you like me to help you with any specific application integration or create configuration files for your domain?
