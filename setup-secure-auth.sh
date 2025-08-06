#!/bin/bash
# Secure CLI setup without service account keys
# For inellasrestorationcenter.org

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

print_header "Secure CLI Authentication Setup (No Service Account Keys)"
print_header "Domain: $DOMAIN"

echo ""
print_status "This script sets up secure CLI authentication without requiring service account keys."
print_status "This approach is more secure and complies with modern security policies."

echo ""
print_warning "Why no service account keys?"
print_warning "🔒 Your organization has disabled service account key creation"
print_warning "✅ This is a security best practice - no long-lived credentials"
print_warning "🎯 We'll use Application Default Credentials instead"

echo ""
read -p "Proceed with secure authentication setup? (y/N): " -n 1 -r
echo

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    print_error "Setup cancelled."
    exit 1
fi

# Check if gcloud is installed
if ! command -v gcloud &> /dev/null; then
    print_error "gcloud CLI is not installed!"
    print_status "Please install it from: https://cloud.google.com/sdk/docs/install"
    exit 1
fi

print_header "Step 1: User Authentication"
print_status "Setting up user authentication with gcloud..."
print_step "This will open your browser for authentication"

# User authentication
gcloud auth login

# Set project
print_status "Setting default project to: $PROJECT_ID"
gcloud config set project "$PROJECT_ID"

# Set organization if we can find it
print_status "Looking for organization: $DOMAIN"
ORG_ID=$(gcloud organizations list --filter="displayName:$DOMAIN" --format="value(name)" 2>/dev/null || echo "")

if [ ! -z "$ORG_ID" ]; then
    print_status "✅ Found organization: $ORG_ID"
    gcloud config set core/organization "$ORG_ID"
else
    print_warning "⚠️ Organization not found or not accessible"
fi

print_header "Step 2: Application Default Credentials"
print_status "Setting up Application Default Credentials for development..."
print_step "This allows applications to authenticate automatically"

gcloud auth application-default login

print_header "Step 3: Service Account Impersonation (Optional)"
print_status "You can impersonate service accounts without downloading keys"
echo ""
print_step "Benefits of impersonation:"
print_step "- No key management required"
print_step "- Better audit trail"
print_step "- Principle of least privilege"
echo ""

read -p "Do you want to set up service account impersonation? (y/N): " -n 1 -r
echo

if [[ $REPLY =~ ^[Yy]$ ]]; then
    print_status "Setting up service account impersonation..."
    
    # Check if service account exists
    SA_EMAIL="inellas-cli-sa@${PROJECT_ID}.iam.gserviceaccount.com"
    
    if gcloud iam service-accounts describe "$SA_EMAIL" &>/dev/null; then
        print_status "✅ Service account found: $SA_EMAIL"
        gcloud config set auth/impersonate_service_account "$SA_EMAIL"
        print_status "✅ Impersonation configured"
    else
        print_warning "⚠️ Service account $SA_EMAIL not found"
        print_status "You can create it later in the Google Cloud Console"
    fi
fi

print_header "Step 4: Verify Authentication"
print_status "Current authentication configuration:"
echo ""
gcloud config list
echo ""
print_status "Authenticated accounts:"
gcloud auth list

print_header "Step 5: Test Access"
print_status "Testing organization access..."

# Test organization access
if gcloud organizations list --filter="displayName:$DOMAIN" --format="value(displayName)" | grep -q "$DOMAIN"; then
    print_status "✅ Organization access confirmed"
else
    print_warning "⚠️ Limited organization access - this is normal for non-admin users"
fi

# Test project access
if gcloud projects describe "$PROJECT_ID" &>/dev/null; then
    print_status "✅ Project access confirmed"
else
    print_warning "⚠️ Project access limited or project doesn't exist"
fi

# Create environment script
print_header "Creating Helper Scripts"

cat > "auth-status.sh" << 'EOF'
#!/bin/bash
# Check authentication status

echo "🔍 Authentication Status Check"
echo "=============================="

echo ""
echo "📋 Current gcloud configuration:"
gcloud config list

echo ""
echo "👤 Authenticated accounts:"
gcloud auth list

echo ""
echo "🔑 Application Default Credentials:"
if [ -f "$HOME/.config/gcloud/application_default_credentials.json" ]; then
    echo "✅ ADC configured"
else
    echo "❌ ADC not set up - run 'gcloud auth application-default login'"
fi

echo ""
echo "🏢 Organization access:"
gcloud organizations list 2>/dev/null || echo "❌ No organization access"

echo ""
echo "📁 Project access:"
gcloud projects list --limit=5 2>/dev/null || echo "❌ Limited project access"
EOF

chmod +x "auth-status.sh"

# Create Python example without keys
cat > "secure-python-example.py" << EOF
#!/usr/bin/env python3
"""
Secure Python example using Application Default Credentials
No service account keys required!
"""

import sys
from google.auth import default
from google.auth.exceptions import DefaultCredentialsError
from googleapiclient.discovery import build
from googleapiclient.errors import HttpError

def authenticate_securely():
    """Authenticate using Application Default Credentials"""
    try:
        credentials, project = default(scopes=[
            'https://www.googleapis.com/auth/cloud-platform',
            'https://www.googleapis.com/auth/admin.directory.user'
        ])
        print("✅ Authentication successful using Application Default Credentials")
        return credentials
    except DefaultCredentialsError as e:
        print(f"❌ Authentication failed: {e}")
        print("💡 Run 'gcloud auth application-default login' first")
        return None

def test_organization_access():
    """Test access to organization"""
    credentials = authenticate_securely()
    if not credentials:
        return
    
    try:
        service = build('cloudresourcemanager', 'v1', credentials=credentials)
        orgs = service.organizations().list().execute()
        
        target_org = None
        for org in orgs.get('organizations', []):
            if org['displayName'] == '$DOMAIN':
                target_org = org
                break
        
        if target_org:
            print(f"✅ Found organization: {target_org['displayName']} (ID: {target_org['name']})")
        else:
            print(f"⚠️ Organization '$DOMAIN' not found or not accessible")
            
    except HttpError as e:
        print(f"❌ Error accessing organizations: {e}")
        print("💡 You may need additional permissions")

def test_user_management():
    """Test user management capabilities"""
    credentials = authenticate_securely()
    if not credentials:
        return
    
    try:
        admin_service = build('admin', 'directory_v1', credentials=credentials)
        
        # Try to list users
        result = admin_service.users().list(domain='$DOMAIN', maxResults=5).execute()
        users = result.get('users', [])
        
        print(f"✅ Found {len(users)} users in $DOMAIN:")
        for user in users[:3]:  # Show first 3 users
            print(f"  - {user['primaryEmail']}")
            
    except HttpError as e:
        if e.resp.status == 403:
            print("⚠️ No admin permissions for user management")
            print("💡 This is normal for non-admin accounts")
        else:
            print(f"❌ Error accessing users: {e}")

if __name__ == "__main__":
    print("🔧 Secure Google Cloud Access Test")
    print("=" * 40)
    print(f"Domain: $DOMAIN")
    print(f"Project: $PROJECT_ID")
    print("")
    
    test_organization_access()
    print("")
    test_user_management()
    
    print("")
    print("🎉 Security test complete!")
    print("💡 No service account keys were used - this is the secure way!")
EOF

chmod +x "secure-python-example.py"

# Create OAuth setup for SSO testing
cat > "setup-oauth-sso.sh" << 'EOF'
#!/bin/bash
# Set up OAuth client for SSO testing

echo "🔐 OAuth Client Setup for SSO Testing"
echo "====================================="

echo ""
echo "Since service account keys are disabled, we'll use OAuth for SSO testing."
echo ""
echo "📋 Steps to create OAuth client:"
echo "1. Go to: https://console.cloud.google.com/apis/credentials"
echo "2. Select project: inellas-sso-project"
echo "3. Click 'Create Credentials' → 'OAuth client ID'"
echo "4. Application type: 'Web application'"
echo "5. Name: 'Inellas SSO Test Client'"
echo "6. Authorized JavaScript origins: 'http://localhost:8000'"
echo "7. Click 'Create'"

echo ""
read -p "Enter your OAuth Client ID: " CLIENT_ID

if [ ! -z "$CLIENT_ID" ]; then
    # Update the SSO test file if it exists
    if [ -f "sso-test.html" ]; then
        sed -i.bak "s/YOUR_CLIENT_ID/$CLIENT_ID/g" sso-test.html
        echo "✅ Updated sso-test.html with your Client ID"
    else
        echo "⚠️ sso-test.html not found - create it first"
    fi
    
    echo "✅ OAuth Client ID saved: $CLIENT_ID"
    echo ""
    echo "🚀 Ready to test SSO!"
    echo "Run: python3 -m http.server 8000"
    echo "Then open: http://localhost:8000/sso-test.html"
fi
EOF

chmod +x "setup-oauth-sso.sh"

print_status "✅ Helper scripts created:"
print_status "   - auth-status.sh (check authentication status)"
print_status "   - secure-python-example.py (Python example without keys)"
print_status "   - setup-oauth-sso.sh (OAuth setup for SSO testing)"

print_header "Setup Complete!"
print_status "🎉 Secure CLI authentication configured for $DOMAIN"
print_status "🔒 No service account keys required - this is more secure!"

echo ""
print_header "What You Can Do Now:"
print_status "1. Run './auth-status.sh' to check your authentication"
print_status "2. Run './secure-python-example.py' to test API access"
print_status "3. Run './setup-oauth-sso.sh' to set up SSO testing"
print_status "4. Use 'gcloud' commands directly with your authenticated account"

echo ""
print_header "Common Commands:"
print_status "gcloud organizations list                    # List organizations"
print_status "gcloud projects list                        # List projects"
print_status "gcloud config list                          # Show configuration"
print_status "gcloud auth list                            # Show authenticated accounts"

echo ""
print_warning "💡 Remember:"
print_warning "- Your authentication is tied to your user account"
print_warning "- No service account keys to manage or rotate"
print_warning "- More secure and audit-friendly"
print_warning "- If you need more permissions, contact your admin"

echo ""
print_status "🎉 You're ready to use Google Cloud CLI securely!"
