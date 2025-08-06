# Create API Keys for CLI Authentication - inellasrestorationcenter.org

## Overview
This guide shows how to create service account keys and API credentials for CLI access to your Google Cloud organization.

## Prerequisites
✅ Google Cloud Organization created (`inellasrestorationcenter.org`)
✅ Super Admin access to your Google Workspace
✅ Project created in your organization

## Method 1: Service Account Keys (Recommended for CLI)

### Step 1: Create Service Account
1. **Go to**: [console.cloud.google.com/iam-admin/serviceaccounts](https://console.cloud.google.com/iam-admin/serviceaccounts)
2. **Select your project**: `inellas-sso-project` (or your project name)
3. **Click "Create Service Account"**
4. **Service account details**:
   - Name: `inellas-cli-service-account`
   - ID: `inellas-cli-sa`
   - Description: `Service account for CLI authentication and automation`
5. **Click "Create and Continue"**

### Step 2: Assign Roles
Assign appropriate roles based on what you need:

**For SSO Management:**
- `Organization Admin` (if you need org-level access)
- `Project Editor` (for project-level access)
- `Service Account Admin` (to manage service accounts)
- `Security Admin` (for IAM and security policies)

**For API Access:**
- `Cloud Identity API Admin`
- `Admin SDK API Admin`
- `OAuth Config Editor`

**Click "Continue" → "Done"**

### Step 3: Create JSON Key
1. **Find your service account** in the list
2. **Click the email address** to open details
3. **Go to "Keys" tab**
4. **Click "Add Key" → "Create new key"**
5. **Select "JSON"** format
6. **Click "Create"**
7. **Save the downloaded JSON file** as `inellas-service-account-key.json`

## Method 2: API Keys for Specific APIs

### Step 1: Create API Key
1. **Go to**: [console.cloud.google.com/apis/credentials](https://console.cloud.google.com/apis/credentials)
2. **Click "Create Credentials" → "API key"**
3. **Copy the generated API key**
4. **Click "Restrict Key" (recommended)**

### Step 2: Restrict API Key
1. **Application restrictions**:
   - Select "IP addresses" if accessing from specific IPs
   - Or "HTTP referrers" for web applications
   - Or "Android apps" / "iOS apps" for mobile

2. **API restrictions**:
   - Select "Restrict key"
   - Choose APIs you need:
     - Cloud Identity API
     - Admin SDK API
     - Google+ API
     - OAuth2 API

3. **Click "Save"**

## Method 3: OAuth 2.0 for CLI Applications

### Step 1: Create OAuth Client for Desktop Application
1. **Go to**: [console.cloud.google.com/apis/credentials](https://console.cloud.google.com/apis/credentials)
2. **Click "Create Credentials" → "OAuth client ID"**
3. **Application type**: "Desktop application"
4. **Name**: `Inellas CLI OAuth Client`
5. **Click "Create"**
6. **Download the JSON file** as `inellas-oauth-desktop.json`

## CLI Configuration Examples

### Option A: Using Service Account (gcloud CLI)

```bash
# Install gcloud CLI if not already installed
# Download from: https://cloud.google.com/sdk/docs/install

# Authenticate with service account
gcloud auth activate-service-account \\
    --key-file=/path/to/inellas-service-account-key.json

# Set default project
gcloud config set project inellas-sso-project

# Set default organization
gcloud config set core/organization $(gcloud organizations list --format="value(name)" --filter="displayName:inellasrestorationcenter.org")

# Verify authentication
gcloud auth list
gcloud config list
```

### Option B: Using OAuth (gcloud CLI)

```bash
# Authenticate with OAuth (interactive)
gcloud auth login

# Or use application default credentials
gcloud auth application-default login

# Set project and organization
gcloud config set project inellas-sso-project
```

### Option C: Using API Keys (curl/REST API)

```bash
# Set your API key
export GOOGLE_API_KEY="your-api-key-here"

# Example: List organizations
curl -H "Authorization: Bearer $GOOGLE_API_KEY" \\
     "https://cloudresourcemanager.googleapis.com/v1/organizations"

# Example: Get organization details
curl -H "Authorization: Bearer $GOOGLE_API_KEY" \\
     "https://cloudresourcemanager.googleapis.com/v1/organizations/your-org-id"
```

## Environment Setup Script

### Create CLI Configuration Script
```bash
#!/bin/bash
# CLI Authentication Setup for inellasrestorationcenter.org

# Set environment variables
export GOOGLE_APPLICATION_CREDENTIALS="./inellas-service-account-key.json"
export GOOGLE_CLOUD_PROJECT="inellas-sso-project"
export GOOGLE_CLOUD_ORGANIZATION="inellasrestorationcenter.org"

# Authenticate with service account
gcloud auth activate-service-account \\
    --key-file="$GOOGLE_APPLICATION_CREDENTIALS"

# Set default configuration
gcloud config set project "$GOOGLE_CLOUD_PROJECT"
gcloud config set core/account "inellas-cli-sa@inellas-sso-project.iam.gserviceaccount.com"

echo "✅ CLI authentication configured for $GOOGLE_CLOUD_ORGANIZATION"
echo "📋 Current configuration:"
gcloud config list
```

## Programming Language Examples

### Python with Service Account
```python
import json
from google.oauth2 import service_account
from googleapiclient.discovery import build

# Load service account credentials
with open('inellas-service-account-key.json', 'r') as f:
    service_account_info = json.load(f)

credentials = service_account.Credentials.from_service_account_info(
    service_account_info,
    scopes=[
        'https://www.googleapis.com/auth/cloud-platform',
        'https://www.googleapis.com/auth/admin.directory.user'
    ]
)

# Build service clients
admin_service = build('admin', 'directory_v1', credentials=credentials)
cloud_service = build('cloudresourcemanager', 'v1', credentials=credentials)

# Example: List users in domain
try:
    users = admin_service.users().list(domain='inellasrestorationcenter.org').execute()
    print(f"Found {len(users.get('users', []))} users")
except Exception as e:
    print(f"Error: {e}")
```

### Node.js with Service Account
```javascript
const { GoogleAuth } = require('google-auth-library');
const { google } = require('googleapis');

// Initialize authentication
const auth = new GoogleAuth({
  keyFile: './inellas-service-account-key.json',
  scopes: [
    'https://www.googleapis.com/auth/cloud-platform',
    'https://www.googleapis.com/auth/admin.directory.user'
  ]
});

// Create service clients
async function initializeServices() {
  const authClient = await auth.getClient();
  
  const admin = google.admin({ version: 'directory_v1', auth: authClient });
  const cloudResourceManager = google.cloudresourcemanager({ version: 'v1', auth: authClient });
  
  return { admin, cloudResourceManager };
}

// Example usage
async function listUsers() {
  const { admin } = await initializeServices();
  
  try {
    const response = await admin.users.list({
      domain: 'inellasrestorationcenter.org'
    });
    
    console.log(`Found ${response.data.users?.length || 0} users`);
  } catch (error) {
    console.error('Error:', error);
  }
}
```

## Security Best Practices

### Service Account Security
1. **Principle of Least Privilege**: Only assign necessary roles
2. **Key Rotation**: Regularly rotate service account keys
3. **Secure Storage**: Never commit keys to version control
4. **Monitor Usage**: Enable audit logging for service account activity

### API Key Security
1. **Restrict APIs**: Only enable APIs you actually use
2. **IP Restrictions**: Limit access to specific IP addresses
3. **Regenerate Regularly**: Rotate API keys periodically
4. **Monitor Quotas**: Set up quota alerts

## Common CLI Commands

### Organization Management
```bash
# List organizations
gcloud organizations list

# Get organization details
gcloud organizations describe [ORGANIZATION_ID]

# List projects in organization
gcloud projects list --filter="parent.id:[ORGANIZATION_ID]"
```

### Identity Management
```bash
# List users (requires Admin SDK API)
gcloud identity users list --organization=[ORGANIZATION_ID]

# List groups
gcloud identity groups list --organization=[ORGANIZATION_ID]
```

### Project Management
```bash
# Create new project
gcloud projects create new-project-id --organization=[ORGANIZATION_ID]

# Enable APIs
gcloud services enable cloudidentity.googleapis.com
gcloud services enable admin.googleapis.com
```

## Troubleshooting

### Common Issues

**Authentication Error:**
```bash
# Check current authentication
gcloud auth list

# Re-authenticate if needed
gcloud auth revoke --all
gcloud auth login
```

**Permission Denied:**
```bash
# Check current project
gcloud config get-value project

# Check IAM permissions
gcloud projects get-iam-policy [PROJECT_ID]
```

**Service Account Issues:**
```bash
# List service accounts
gcloud iam service-accounts list

# Check service account keys
gcloud iam service-accounts keys list --iam-account=[EMAIL]
```

## File Organization

After setup, your directory should contain:
```
google-sso-setup/
├── inellas-service-account-key.json    # Service account credentials
├── inellas-oauth-desktop.json          # OAuth credentials  
├── cli-setup.sh                        # Configuration script
├── api-examples/                       # Code examples
│   ├── python-example.py
│   └── nodejs-example.js
└── README.md                          # This documentation
```

## What's Next?

1. **Test CLI access** with the service account
2. **Configure your development environment**
3. **Set up automated scripts** for user management
4. **Implement SSO integration** in your applications
5. **Monitor and audit** API usage

Your CLI authentication is now ready for managing your `inellasrestorationcenter.org` organization!
