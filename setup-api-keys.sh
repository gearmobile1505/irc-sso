#!/bin/bash
# Interactive script to create API keys and service accounts for CLI authentication

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_header() {
    echo -e "${BLUE}=== $1 ===${NC}"
}

print_step() {
    echo -e "${BLUE}➤${NC} $1"
}

DOMAIN="inellasrestorationcenter.org"
PROJECT_ID="inellas-sso-project"

print_header "Google Cloud API Keys & CLI Authentication Setup"
print_header "Domain: $DOMAIN"

echo ""
print_status "This script will help you create API keys and service accounts for CLI access"
print_status "to your Google Cloud organization and SSO management."

echo ""
print_warning "Prerequisites:"
print_warning "✅ Google Cloud organization exists for $DOMAIN"
print_warning "✅ Project '$PROJECT_ID' is created"
print_warning "✅ You have Organization Admin or Project Owner role"

echo ""
read -p "Do you meet all prerequisites? (y/N): " -n 1 -r
echo

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    print_error "Please complete the organization setup first using ./setup-organization.sh"
    exit 1
fi

# Select authentication method
print_header "Choose Authentication Method"
echo ""
echo "1) Service Account Key (Recommended for automation/scripts)"
echo "2) API Keys (For specific API calls)"
echo "3) OAuth Client (For interactive CLI applications)"
echo "4) All of the above (Complete setup)"
echo ""
read -p "Select option (1-4): " -n 1 -r METHOD
echo

case $METHOD in
    1|4)
        print_header "Creating Service Account"
        echo ""
        print_step "1. Go to: https://console.cloud.google.com/iam-admin/serviceaccounts"
        print_step "2. Ensure project '$PROJECT_ID' is selected"
        print_step "3. Click 'Create Service Account'"
        print_step "4. Service account name: 'inellas-cli-service-account'"
        print_step "5. Service account ID: 'inellas-cli-sa'"
        print_step "6. Description: 'CLI authentication for $DOMAIN'"
        print_step "7. Click 'Create and Continue'"
        echo ""
        print_step "8. Grant these roles:"
        print_step "   - Organization Admin (for org-level access)"
        print_step "   - Project Editor (for project access)"
        print_step "   - Service Account Admin"
        print_step "   - Security Admin"
        print_step "9. Click 'Continue' then 'Done'"
        echo ""
        read -p "Press Enter after creating the service account..."
        
        print_header "Creating Service Account Key"
        echo ""
        print_step "1. Click on the service account email to open details"
        print_step "2. Go to 'Keys' tab"
        print_step "3. Click 'Add Key' → 'Create new key'"
        print_step "4. Select 'JSON' format"
        print_step "5. Click 'Create'"
        print_step "6. Save the downloaded file as 'inellas-service-account-key.json'"
        echo ""
        read -p "Press Enter after downloading the service account key..."
        
        # Create service account setup script
        cat > "setup-service-account.sh" << 'EOF'
#!/bin/bash
# Service Account Authentication Setup

# Check if key file exists
if [ ! -f "inellas-service-account-key.json" ]; then
    echo "❌ Service account key file not found!"
    echo "Please download 'inellas-service-account-key.json' from Google Cloud Console"
    exit 1
fi

# Set environment variables
export GOOGLE_APPLICATION_CREDENTIALS="./inellas-service-account-key.json"
export GOOGLE_CLOUD_PROJECT="inellas-sso-project"

echo "✅ Environment variables set:"
echo "GOOGLE_APPLICATION_CREDENTIALS=$GOOGLE_APPLICATION_CREDENTIALS"
echo "GOOGLE_CLOUD_PROJECT=$GOOGLE_CLOUD_PROJECT"

# Authenticate with gcloud (if installed)
if command -v gcloud &> /dev/null; then
    echo "🔧 Configuring gcloud CLI..."
    gcloud auth activate-service-account --key-file="$GOOGLE_APPLICATION_CREDENTIALS"
    gcloud config set project "$GOOGLE_CLOUD_PROJECT"
    
    echo ""
    echo "✅ gcloud CLI configured successfully!"
    echo "Current configuration:"
    gcloud config list
else
    echo "⚠️ gcloud CLI not installed. Install from: https://cloud.google.com/sdk/docs/install"
fi

echo ""
echo "🎉 Service account authentication is ready!"
echo "You can now use this service account for CLI access and automation."
EOF
        chmod +x "setup-service-account.sh"
        print_status "✅ Created setup-service-account.sh"
        ;;
esac

case $METHOD in
    2|4)
        print_header "Creating API Keys"
        echo ""
        print_step "1. Go to: https://console.cloud.google.com/apis/credentials"
        print_step "2. Ensure project '$PROJECT_ID' is selected"
        print_step "3. Click 'Create Credentials' → 'API key'"
        print_step "4. Copy the generated API key"
        print_step "5. Click 'Restrict Key'"
        echo ""
        print_step "6. API restrictions - Enable these APIs:"
        print_step "   - Cloud Identity API"
        print_step "   - Admin SDK API"
        print_step "   - Google+ API"
        print_step "   - OAuth2 API"
        print_step "7. Click 'Save'"
        echo ""
        read -p "Paste your API key here: " API_KEY
        
        if [ ! -z "$API_KEY" ]; then
            # Create API key configuration
            cat > "api-config.json" << EOF
{
  "domain": "$DOMAIN",
  "project_id": "$PROJECT_ID",
  "api_key": "$API_KEY",
  "endpoints": {
    "cloud_resource_manager": "https://cloudresourcemanager.googleapis.com/v1",
    "admin_sdk": "https://admin.googleapis.com/admin/directory/v1",
    "cloud_identity": "https://cloudidentity.googleapis.com/v1"
  }
}
EOF
            
            # Create API testing script
            cat > "test-api-key.sh" << EOF
#!/bin/bash
# Test API key functionality

API_KEY="$API_KEY"

echo "🔍 Testing API key functionality..."

# Test Cloud Resource Manager API
echo "Testing Cloud Resource Manager API..."
curl -s -H "X-Goog-Api-Key: \$API_KEY" \\
     "https://cloudresourcemanager.googleapis.com/v1/organizations" \\
     | jq '.organizations[] | select(.displayName=="$DOMAIN")'

# Test Admin SDK API (requires domain admin)
echo ""
echo "Testing Admin SDK API..."
curl -s -H "Authorization: Bearer \$API_KEY" \\
     "https://admin.googleapis.com/admin/directory/v1/users?domain=$DOMAIN" \\
     | jq '.users[0].primaryEmail // "No users found or insufficient permissions"'

echo ""
echo "✅ API key testing complete!"
EOF
            chmod +x "test-api-key.sh"
            
            print_status "✅ API key saved to api-config.json"
            print_status "✅ Created test-api-key.sh for testing"
        fi
        ;;
esac

case $METHOD in
    3|4)
        print_header "Creating OAuth Client for Desktop"
        echo ""
        print_step "1. Go to: https://console.cloud.google.com/apis/credentials"
        print_step "2. Ensure project '$PROJECT_ID' is selected"
        print_step "3. Click 'Create Credentials' → 'OAuth client ID'"
        print_step "4. Application type: 'Desktop application'"
        print_step "5. Name: 'Inellas CLI OAuth Client'"
        print_step "6. Click 'Create'"
        print_step "7. Download the JSON file as 'inellas-oauth-desktop.json'"
        echo ""
        read -p "Press Enter after downloading the OAuth client JSON..."
        
        # Create OAuth setup script
        cat > "setup-oauth.sh" << 'EOF'
#!/bin/bash
# OAuth Authentication Setup

# Check if OAuth file exists
if [ ! -f "inellas-oauth-desktop.json" ]; then
    echo "❌ OAuth client file not found!"
    echo "Please download 'inellas-oauth-desktop.json' from Google Cloud Console"
    exit 1
fi

echo "✅ OAuth client configuration found"

# Setup gcloud OAuth (if installed)
if command -v gcloud &> /dev/null; then
    echo "🔧 Setting up gcloud OAuth authentication..."
    
    # Interactive OAuth login
    gcloud auth login
    
    # Set project
    gcloud config set project inellas-sso-project
    
    # Application default credentials
    gcloud auth application-default login
    
    echo ""
    echo "✅ OAuth authentication configured!"
    echo "Current authentication:"
    gcloud auth list
else
    echo "⚠️ gcloud CLI not installed. Install from: https://cloud.google.com/sdk/docs/install"
fi

echo ""
echo "🎉 OAuth authentication is ready for interactive CLI usage!"
EOF
        chmod +x "setup-oauth.sh"
        print_status "✅ Created setup-oauth.sh"
        ;;
esac

# Create comprehensive CLI examples
print_header "Creating CLI Examples"

# Python example
cat > "python-cli-example.py" << EOF
#!/usr/bin/env python3
"""
Example CLI script using Google Cloud APIs
Domain: $DOMAIN
"""

import json
import os
from google.oauth2 import service_account
from googleapiclient.discovery import build

def authenticate_service_account():
    """Authenticate using service account"""
    key_file = 'inellas-service-account-key.json'
    
    if not os.path.exists(key_file):
        print(f"❌ Service account key file '{key_file}' not found!")
        return None
    
    with open(key_file, 'r') as f:
        service_account_info = json.load(f)
    
    credentials = service_account.Credentials.from_service_account_info(
        service_account_info,
        scopes=[
            'https://www.googleapis.com/auth/cloud-platform',
            'https://www.googleapis.com/auth/admin.directory.user'
        ]
    )
    
    return credentials

def list_organization_users():
    """List users in the organization"""
    credentials = authenticate_service_account()
    if not credentials:
        return
    
    try:
        admin_service = build('admin', 'directory_v1', credentials=credentials)
        
        result = admin_service.users().list(domain='$DOMAIN').execute()
        users = result.get('users', [])
        
        print(f"✅ Found {len(users)} users in $DOMAIN:")
        for user in users:
            print(f"  - {user['primaryEmail']} ({user['name']['fullName']})")
            
    except Exception as e:
        print(f"❌ Error listing users: {e}")

def list_projects():
    """List projects in the organization"""
    credentials = authenticate_service_account()
    if not credentials:
        return
    
    try:
        service = build('cloudresourcemanager', 'v1', credentials=credentials)
        
        # First get organization ID
        orgs = service.organizations().list().execute()
        org_id = None
        for org in orgs.get('organizations', []):
            if org['displayName'] == '$DOMAIN':
                org_id = org['name']
                break
        
        if org_id:
            projects = service.projects().list(filter=f'parent.id:{org_id.split("/")[1]}').execute()
            project_list = projects.get('projects', [])
            
            print(f"✅ Found {len(project_list)} projects:")
            for project in project_list:
                print(f"  - {project['projectId']} ({project['name']})")
        else:
            print(f"❌ Organization $DOMAIN not found")
            
    except Exception as e:
        print(f"❌ Error listing projects: {e}")

if __name__ == "__main__":
    print(f"🔧 Google Cloud CLI Example for $DOMAIN")
    print("=" * 50)
    
    list_organization_users()
    print()
    list_projects()
EOF

chmod +x "python-cli-example.py"

# Bash example using gcloud
cat > "bash-cli-example.sh" << EOF
#!/bin/bash
# Bash CLI examples using gcloud for $DOMAIN

set -e

echo "🔧 Google Cloud CLI Examples for $DOMAIN"
echo "================================================"

# Ensure authentication
if [ -f "inellas-service-account-key.json" ]; then
    echo "🔑 Authenticating with service account..."
    gcloud auth activate-service-account --key-file=inellas-service-account-key.json --quiet
    gcloud config set project $PROJECT_ID --quiet
fi

# List organizations
echo ""
echo "📋 Organizations:"
gcloud organizations list --filter="displayName:$DOMAIN"

# Get organization ID
ORG_ID=\$(gcloud organizations list --filter="displayName:$DOMAIN" --format="value(name)")

if [ ! -z "\$ORG_ID" ]; then
    echo ""
    echo "📋 Projects in organization:"
    gcloud projects list --filter="parent.id:\${ORG_ID##*/}"
    
    echo ""
    echo "📋 IAM policies for organization:"
    gcloud organizations get-iam-policy "\$ORG_ID" --flatten="bindings[].members" --format="table(bindings.role,bindings.members)"
else
    echo "❌ Organization $DOMAIN not found"
fi

# List enabled APIs
echo ""
echo "📋 Enabled APIs in project:"
gcloud services list --enabled

echo ""
echo "✅ CLI examples completed!"
EOF

chmod +x "bash-cli-example.sh"

# Create summary document
cat > "cli-auth-summary.md" << EOF
# CLI Authentication Summary - $DOMAIN

## ✅ Setup Complete!

Your CLI authentication for **$DOMAIN** is now configured.

## Files Created:

### Authentication
- \`inellas-service-account-key.json\` - Service account credentials (download from console)
- \`inellas-oauth-desktop.json\` - OAuth client credentials (download from console)
- \`api-config.json\` - API key configuration
- \`setup-service-account.sh\` - Service account setup script
- \`setup-oauth.sh\` - OAuth setup script

### Examples & Testing
- \`python-cli-example.py\` - Python CLI examples
- \`bash-cli-example.sh\` - Bash/gcloud examples
- \`test-api-key.sh\` - API key testing script

## Quick Start:

### 1. Service Account Authentication
\`\`\`bash
# Download service account key from console, then:
./setup-service-account.sh
\`\`\`

### 2. OAuth Authentication  
\`\`\`bash
# Download OAuth client JSON from console, then:
./setup-oauth.sh
\`\`\`

### 3. Test Your Setup
\`\`\`bash
# Test with Python
./python-cli-example.py

# Test with gcloud CLI
./bash-cli-example.sh

# Test API key
./test-api-key.sh
\`\`\`

## Environment Variables:
\`\`\`bash
export GOOGLE_APPLICATION_CREDENTIALS="./inellas-service-account-key.json"
export GOOGLE_CLOUD_PROJECT="$PROJECT_ID"
\`\`\`

## Common Commands:
\`\`\`bash
# List organizations
gcloud organizations list

# Set project
gcloud config set project $PROJECT_ID

# List users (requires admin permissions)
gcloud identity users list --organization=\$(gcloud organizations list --filter="displayName:$DOMAIN" --format="value(name)")
\`\`\`

## Security Notes:
- 🔒 Never commit service account keys to version control
- 🔄 Rotate keys regularly
- 👥 Use principle of least privilege for role assignments
- 📊 Monitor API usage and audit logs

## Next Steps:
1. Test all authentication methods
2. Implement automated scripts for user management
3. Set up monitoring and alerting
4. Configure CI/CD pipelines with service accounts

🎉 **Your CLI authentication is ready for $DOMAIN!**
EOF

print_header "Setup Complete!"
print_status "✅ CLI authentication configuration created"
print_status "✅ Example scripts generated"
print_status "✅ Testing scripts prepared"
print_status "📄 Summary saved to: cli-auth-summary.md"

echo ""
print_header "Next Steps:"
print_status "1. Download required credential files from Google Cloud Console"
print_status "2. Run the appropriate setup script (service account or OAuth)"
print_status "3. Test your authentication with the example scripts"
print_status "4. Start using the CLI for your $DOMAIN organization!"

echo ""
print_status "🎉 Your CLI authentication setup is complete!"
