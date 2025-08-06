# Alternative Authentication Methods - No Service Account Keys Required

## 🚨 Issue: Service Account Key Creation Disabled

Your organization has enforced the policy `iam.disableServiceAccountKeyCreation` which prevents creating downloadable JSON keys for service accounts. This is a **security best practice**.

## ✅ Secure Alternatives (Recommended)

### Method 1: Workload Identity Federation (Best Practice)

This allows you to authenticate without storing long-lived credentials.

#### For GitHub Actions:
```yaml
name: Google Cloud Authentication
on: [push]

jobs:
  deploy:
    runs-on: ubuntu-latest
    permissions:
      contents: read
      id-token: write
    
    steps:
    - uses: actions/checkout@v3
    
    - id: 'auth'
      uses: 'google-github-actions/auth@v1'
      with:
        workload_identity_provider: 'projects/PROJECT_NUMBER/locations/global/workloadIdentityPools/POOL_ID/providers/PROVIDER_ID'
        service_account: 'inellas-cli-sa@inellas-sso-project.iam.gserviceaccount.com'
    
    - name: 'Set up Cloud SDK'
      uses: 'google-github-actions/setup-gcloud@v1'
    
    - name: 'Use gcloud CLI'
      run: 'gcloud info'
```

#### For Local Development:
```bash
# Use Application Default Credentials (ADC)
gcloud auth application-default login

# This creates credentials that applications can use automatically
# without requiring service account keys
```

### Method 2: User Account Authentication with gcloud

This is the simplest approach for CLI access:

```bash
# Interactive login (opens browser)
gcloud auth login

# Set your project
gcloud config set project inellas-sso-project

# Set organization
gcloud config set core/organization $(gcloud organizations list --format="value(name)" --filter="displayName:inellasrestorationcenter.org")

# For application development, set up ADC
gcloud auth application-default login
```

### Method 3: Impersonation (No Keys Required)

You can impersonate service accounts without downloading keys:

```bash
# Authenticate as your user account
gcloud auth login

# Impersonate the service account for specific commands
gcloud --impersonate-service-account=inellas-cli-sa@inellas-sso-project.iam.gserviceaccount.com \
  organizations list

# Set default impersonation
gcloud config set auth/impersonate_service_account inellas-cli-sa@inellas-sso-project.iam.gserviceaccount.com
```

### Method 4: OAuth 2.0 Client (Desktop Application)

This method still works and doesn't require service account keys:

1. **Create OAuth Client** (as described in the original guide)
2. **Use for interactive applications**
3. **No long-lived credentials stored**

## 🔧 Updated Setup Scripts

### Secure CLI Setup (No Service Account Keys)
```bash
#!/bin/bash
# Secure CLI setup without service account keys

echo "🔐 Setting up secure CLI authentication for inellasrestorationcenter.org"

# Method 1: User authentication
echo "Setting up user authentication..."
gcloud auth login

# Set project
gcloud config set project inellas-sso-project

# Set up Application Default Credentials for development
echo "Setting up Application Default Credentials..."
gcloud auth application-default login

# Optional: Set up service account impersonation
read -p "Do you want to set up service account impersonation? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Setting up service account impersonation..."
    gcloud config set auth/impersonate_service_account inellas-cli-sa@inellas-sso-project.iam.gserviceaccount.com
fi

echo "✅ Secure authentication setup complete!"
echo ""
echo "📋 Current configuration:"
gcloud config list
gcloud auth list
```

### Python Example (Using ADC - No Keys)
```python
#!/usr/bin/env python3
"""
Secure Python CLI example using Application Default Credentials
No service account keys required!
"""

from google.auth import default
from googleapiclient.discovery import build

def authenticate_with_adc():
    """Authenticate using Application Default Credentials"""
    try:
        # This automatically uses gcloud credentials
        credentials, project = default(scopes=[
            'https://www.googleapis.com/auth/cloud-platform',
            'https://www.googleapis.com/auth/admin.directory.user'
        ])
        return credentials
    except Exception as e:
        print(f"❌ Authentication failed: {e}")
        print("Run 'gcloud auth application-default login' first")
        return None

def list_organization_users():
    """List users in the organization"""
    credentials = authenticate_with_adc()
    if not credentials:
        return
    
    try:
        admin_service = build('admin', 'directory_v1', credentials=credentials)
        
        result = admin_service.users().list(domain='inellasrestorationcenter.org').execute()
        users = result.get('users', [])
        
        print(f"✅ Found {len(users)} users in inellasrestorationcenter.org:")
        for user in users:
            print(f"  - {user['primaryEmail']} ({user['name']['fullName']})")
            
    except Exception as e:
        print(f"❌ Error listing users: {e}")
        print("Make sure you have admin permissions or set up impersonation")

if __name__ == "__main__":
    print("🔧 Secure Google Cloud CLI Example")
    print("=" * 40)
    list_organization_users()
```

## 🛠️ If You Must Use Service Account Keys

If your organization absolutely requires service account keys, an admin needs to modify the organization policy:

### Steps for Organization Policy Administrator:

1. **Go to**: [console.cloud.google.com/iam-admin/orgpolicies](https://console.cloud.google.com/iam-admin/orgpolicies)
2. **Find policy**: `iam.disableServiceAccountKeyCreation`
3. **Click "Manage Policy"**
4. **Override the policy**:
   - **Enforcement**: "Not enforced" 
   - **Or create exceptions** for specific projects/service accounts
5. **Save the policy**

### Policy Configuration Example:
```yaml
# Organization Policy YAML
name: organizations/ORGANIZATION_ID/policies/iam.disableServiceAccountKeyCreation
spec:
  rules:
  - enforce: false  # Disable the constraint
# OR for specific projects:
  - condition:
      expression: "resource.matchTag('environment', 'development')"
    enforce: false
```

## 🎯 Recommended Approach for Your Use Case

Since you want to test SSO quickly, here's the fastest secure approach:

### 1. Use Your User Account
```bash
# Simple and secure - no keys needed
gcloud auth login
gcloud config set project inellas-sso-project
```

### 2. For Applications, Use ADC
```bash
# Set up application default credentials
gcloud auth application-default login
```

### 3. Test SSO with OAuth Client
- Create OAuth client (this still works)
- Use for your SSO testing HTML page
- No service account keys required

## 🔄 Migration from Service Account Keys

If you had plans to use service account keys, here's how to migrate:

### Before (Service Account Keys):
```python
# Old approach - requires downloaded JSON key
credentials = service_account.Credentials.from_service_account_file(
    'service-account-key.json'
)
```

### After (Application Default Credentials):
```python
# New approach - uses gcloud credentials automatically
from google.auth import default
credentials, project = default()
```

## ✅ Benefits of This Approach

1. **More Secure**: No long-lived credentials to manage
2. **Easier**: No key rotation required
3. **Audit-Friendly**: Better tracking of who accesses what
4. **Compliance**: Meets modern security standards

Would you like me to create updated scripts using these secure authentication methods?
