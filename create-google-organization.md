# How to Create Google Cloud Organization for inellasrestorationcenter.org

## Overview
Creating a Google Cloud Organization will centralize your SSO setup and provide better management for your domain's cloud resources.

## Prerequisites
✅ You already have: Google Workspace domain (`inellasrestorationcenter.org`)
✅ Super Admin access to your Google Workspace

## Step-by-Step Organization Creation

### Step 1: Access Google Cloud Console
1. **Go to**: [console.cloud.google.com](https://console.cloud.google.com)
2. **Sign in** with your `@inellasrestorationcenter.org` admin account
3. **Accept Google Cloud terms** if prompted

### Step 2: Create Organization (Automatic)
When you first access Google Cloud Console with a Google Workspace account:

1. **Google Cloud will automatically detect your Workspace domain**
2. **An organization will be created automatically** named after your domain
3. **You'll see**: "inellasrestorationcenter.org" as your organization

### Step 3: Verify Organization Creation
1. **Click the dropdown** at the top of the console (next to "Google Cloud")
2. **You should see**: `inellasrestorationcenter.org` listed as your organization
3. **If you don't see it**, follow the manual steps below

### Step 4: Manual Organization Setup (If Needed)

If organization wasn't created automatically:

1. **In Google Cloud Console**, click the project dropdown
2. **Click "New Project"**
3. **In the "Organization" field**, you should see `inellasrestorationcenter.org`
4. **If not visible**:
   - Go to [admin.google.com](https://admin.google.com)
   - Navigate to **Apps** → **Additional Google services**
   - **Enable "Google Cloud Platform"**
   - Return to Google Cloud Console

### Step 5: Configure Organization Settings

1. **Go to**: [console.cloud.google.com/iam-admin/settings](https://console.cloud.google.com/iam-admin/settings)
2. **Verify organization details**:
   - Organization ID: (will be auto-generated)
   - Organization Name: `inellasrestorationcenter.org`
   - Directory Customer ID: (linked to your Workspace)

### Step 6: Set Up Billing (Optional but Recommended)

1. **Go to**: [console.cloud.google.com/billing](https://console.cloud.google.com/billing)
2. **Create billing account**:
   - Account name: `Inellas Restoration Center`
   - Country: United States (or your country)
   - Currency: USD
3. **Add payment method** (credit card)
4. **Link to organization**

## Organization Benefits for SSO

### Centralized Identity Management
- All projects under one organization
- Unified IAM policies
- Domain-wide authentication controls

### Enhanced Security
- Organization-level security policies
- Centralized audit logging
- Better compliance controls

### Cost Management
- Consolidated billing
- Organization-wide budgets
- Resource usage tracking

## Verify Organization is Ready for SSO

### Check Organization Status
```bash
# If you have gcloud CLI installed
gcloud organizations list

# Should show:
# DISPLAY_NAME: inellasrestorationcenter.org
# ID: [ORGANIZATION_ID]
# DIRECTORY_CUSTOMER_ID: [CUSTOMER_ID]
```

### Verify Domain Ownership
1. **Go to**: [console.cloud.google.com/iam-admin/settings](https://console.cloud.google.com/iam-admin/settings)
2. **Check**: Domain verification status should be ✅ Verified
3. **Confirm**: Organization admin is your Workspace super admin

## Next Steps After Organization Creation

### 1. Create SSO Project
```bash
# Project structure:
Organization: inellasrestorationcenter.org
  └── Project: inellas-sso-project
      ├── APIs: Identity, OAuth, Admin SDK
      ├── Credentials: OAuth 2.0 Client IDs
      └── Service Accounts: (if needed)
```

### 2. Enable Required APIs
1. **Go to**: [console.cloud.google.com/apis/library](https://console.cloud.google.com/apis/library)
2. **Enable these APIs**:
   - Cloud Identity API
   - Admin SDK API
   - Google+ API (for profile data)
   - OAuth2 API

### 3. Configure OAuth Consent Screen
1. **Go to**: APIs & Services → OAuth consent screen
2. **User Type**: Internal (for organization users only)
3. **App Information**:
   - App name: `Inellas Restoration Center SSO`
   - User support email: Your admin email
   - Developer contact: Your admin email
4. **Authorized domains**: `inellasrestorationcenter.org`

## Troubleshooting Organization Creation

### Issue: Organization Not Appearing
**Solution**:
1. Ensure you're signed in as Super Admin
2. Enable Google Cloud Platform in Workspace Admin Console
3. Clear browser cache and try again
4. Contact Google Workspace support

### Issue: Billing Required Error
**Solution**:
1. Many organization features are free
2. Set up billing account for advanced features
3. Use free tier limits for testing

### Issue: Domain Verification Failed
**Solution**:
1. Verify domain in Google Search Console first
2. Ensure MX records point to Google
3. Check DNS propagation

## Organization Structure Best Practices

### Recommended Project Structure
```
inellasrestorationcenter.org (Organization)
├── inellas-sso-production (Production SSO)
├── inellas-sso-testing (Testing/Development)
├── inellas-apps-prod (Production applications)
└── inellas-apps-dev (Development applications)
```

### IAM Roles to Assign
- **Organization Admin**: Your super admin account
- **Project Creator**: IT administrators
- **Security Admin**: Security team members

## Verification Checklist

After completing setup:

- [ ] Organization `inellasrestorationcenter.org` is visible in Cloud Console
- [ ] You have Organization Admin role
- [ ] Domain is verified and linked
- [ ] Billing account is set up (optional)
- [ ] Required APIs can be enabled
- [ ] OAuth consent screen can be configured

## What's Next?

Once your organization is created:

1. **Create your first SSO project**
2. **Enable Identity APIs**
3. **Create OAuth credentials**
4. **Test SSO with the HTML file I created earlier**
5. **Configure real applications for your team**

The organization provides the foundation for enterprise-grade SSO management for your restoration center!
