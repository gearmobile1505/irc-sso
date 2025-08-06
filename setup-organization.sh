#!/bin/bash
# Quick organization setup script for inellasrestorationcenter.org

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

print_header "Google Cloud Organization Setup"
print_header "Domain: $DOMAIN"

echo ""
print_status "This script will guide you through creating a Google Cloud Organization"
print_status "for your existing Google Workspace domain: $DOMAIN"

echo ""
print_warning "Prerequisites:"
print_warning "✅ You have Super Admin access to $DOMAIN Google Workspace"
print_warning "✅ You can access admin.google.com with your admin account"
print_warning "✅ Your account shows: 'This account is managed by $DOMAIN'"

echo ""
read -p "Do you meet all prerequisites? (y/N): " -n 1 -r
echo

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    print_error "Please ensure you meet all prerequisites before proceeding."
    exit 1
fi

print_header "Step 1: Access Google Cloud Console"
echo ""
print_step "1. Open your browser and go to: https://console.cloud.google.com"
print_step "2. Sign in with your @$DOMAIN admin account"
print_step "3. Accept Google Cloud Platform terms if prompted"
echo ""
print_status "📱 The organization should be created automatically when you first access the console"
echo ""
read -p "Press Enter after you've accessed Google Cloud Console..."

print_header "Step 2: Verify Organization Creation"
echo ""
print_step "In Google Cloud Console:"
print_step "1. Look at the top of the page - click the project dropdown"
print_step "2. You should see '$DOMAIN' listed as your organization"
print_step "3. If you see it, your organization is ready! ✅"
echo ""
read -p "Can you see '$DOMAIN' as your organization? (y/N): " -n 1 -r
echo

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    print_warning "Organization not visible. Let's enable it manually..."
    echo ""
    print_step "Manual Setup Steps:"
    print_step "1. Go to: https://admin.google.com"
    print_step "2. Navigate to: Apps → Additional Google services"
    print_step "3. Find 'Google Cloud Platform' and enable it"
    print_step "4. Return to console.cloud.google.com"
    print_step "5. Refresh the page"
    echo ""
    read -p "Press Enter after enabling Google Cloud Platform in Workspace..."
fi

print_header "Step 3: Create SSO Project"
echo ""
print_status "Now let's create a project for SSO configuration:"
echo ""
print_step "1. In Google Cloud Console, click 'Select a project' → 'New Project'"
print_step "2. Project name: 'inellas-sso-project'"
print_step "3. Organization: Select '$DOMAIN'"
print_step "4. Click 'Create'"
echo ""
read -p "Press Enter after creating the SSO project..."

print_header "Step 4: Enable Required APIs"
echo ""
print_status "Enable these APIs for SSO functionality:"
echo ""
print_step "1. Go to: APIs & Services → Library"
print_step "2. Search and enable: 'Cloud Identity API'"
print_step "3. Search and enable: 'Admin SDK API'"
print_step "4. Search and enable: 'Google+ API'"
echo ""
read -p "Press Enter after enabling the APIs..."

print_header "Step 5: Configure OAuth Consent Screen"
echo ""
print_step "1. Go to: APIs & Services → OAuth consent screen"
print_step "2. User Type: Select 'Internal'"
print_step "3. App name: 'Inellas Restoration Center SSO'"
print_step "4. User support email: Your admin email"
print_step "5. Authorized domains: Add '$DOMAIN'"
print_step "6. Click 'Save and Continue'"
echo ""
read -p "Press Enter after configuring OAuth consent screen..."

print_header "Step 6: Create OAuth Credentials"
echo ""
print_step "1. Go to: APIs & Services → Credentials"
print_step "2. Click 'Create Credentials' → 'OAuth client ID'"
print_step "3. Application type: 'Web application'"
print_step "4. Name: 'Inellas SSO Client'"
print_step "5. Authorized JavaScript origins: 'http://localhost:8000'"
print_step "6. Click 'Create'"
print_step "7. Copy the Client ID (starts with numbers, ends with .apps.googleusercontent.com)"
echo ""

# Prompt for client ID
echo ""
read -p "Paste your OAuth Client ID here: " CLIENT_ID

if [ -z "$CLIENT_ID" ]; then
    print_error "Client ID is required to proceed."
    exit 1
fi

# Update the test file with the client ID
print_status "Updating sso-test.html with your Client ID..."

if [ -f "sso-test.html" ]; then
    # Use sed to replace the placeholder with actual client ID
    sed -i.bak "s/YOUR_CLIENT_ID/$CLIENT_ID/g" sso-test.html
    print_status "✅ sso-test.html updated with your Client ID"
else
    print_warning "sso-test.html not found. Creating it..."
    
    # Create the test file with the actual client ID
    cat > sso-test.html << EOF
<!DOCTYPE html>
<html>
<head>
    <title>SSO Test - Inellas Restoration Center</title>
    <script src="https://accounts.google.com/gsi/client" async defer></script>
    <style>
        body { font-family: Arial, sans-serif; max-width: 800px; margin: 50px auto; padding: 20px; }
        .container { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h1 { color: #4285f4; text-align: center; }
        .g_id_signin { margin: 20px auto; text-align: center; }
        #result { margin-top: 20px; padding: 15px; border-radius: 5px; }
        .success { background-color: #d4edda; color: #155724; }
        .error { background-color: #f8d7da; color: #721c24; }
    </style>
</head>
<body>
    <div class="container">
        <h1>🔐 Google SSO Test - Inellas Restoration Center</h1>
        
        <div id="g_id_onload"
             data-client_id="$CLIENT_ID.apps.googleusercontent.com"
             data-callback="handleCredentialResponse"
             data-hosted_domain="$DOMAIN"
             data-auto_prompt="false">
        </div>
        
        <div class="g_id_signin" 
             data-type="standard" 
             data-size="large" 
             data-theme="outline" 
             data-text="sign_in_with">
        </div>
        
        <div id="result"></div>
    </div>

    <script>
        function handleCredentialResponse(response) {
            const responsePayload = decodeJwtResponse(response.credential);
            const resultDiv = document.getElementById('result');
            
            if (responsePayload.hd === '$DOMAIN') {
                resultDiv.className = 'success';
                resultDiv.innerHTML = 
                    \`<h2>✅ SSO Success!</h2>
                     <p><strong>Welcome:</strong> \${responsePayload.name}</p>
                     <p><strong>Email:</strong> \${responsePayload.email}</p>
                     <p><strong>Domain:</strong> \${responsePayload.hd}</p>\`;
            } else {
                resultDiv.className = 'error';
                resultDiv.innerHTML = 
                    \`<h2>❌ Access Denied</h2>
                     <p>Must use @$DOMAIN email</p>\`;
            }
        }
        
        function decodeJwtResponse(token) {
            var base64Url = token.split('.')[1];
            var base64 = base64Url.replace(/-/g, '+').replace(/_/g, '/');
            var jsonPayload = decodeURIComponent(atob(base64).split('').map(function(c) {
                return '%' + ('00' + c.charCodeAt(0).toString(16)).slice(-2);
            }).join(''));
            return JSON.parse(jsonPayload);
        }
    </script>
</body>
</html>
EOF
    
    print_status "✅ Created sso-test.html with your Client ID"
fi

# Create organization summary
cat > "organization-summary.md" << EOF
# Google Cloud Organization Summary

## ✅ Organization Created Successfully!

**Domain:** $DOMAIN
**Organization Type:** Google Workspace-linked
**Client ID:** $CLIENT_ID

## What You Now Have:

### Google Cloud Organization
- ✅ Centralized identity management
- ✅ Unified billing and resource management  
- ✅ Organization-level security policies
- ✅ Domain-verified authentication

### SSO Project Setup
- ✅ Project: inellas-sso-project
- ✅ Required APIs enabled
- ✅ OAuth consent screen configured
- ✅ OAuth credentials created

## Ready to Test!

Your SSO test file has been configured with your credentials:
- File: \`sso-test.html\`
- Client ID: \`$CLIENT_ID\`
- Domain: \`$DOMAIN\`

## Next Steps:

1. **Test SSO immediately**:
   \`\`\`bash
   python3 -m http.server 8000
   # Then open: http://localhost:8000/sso-test.html
   \`\`\`

2. **Configure real applications**:
   - Use Client ID: \`$CLIENT_ID\`
   - Domain restriction: \`$DOMAIN\`
   - Authorized origins: Add your app URLs

3. **Security recommendations**:
   - Review organization IAM policies
   - Set up audit logging
   - Configure session timeouts

## Support Resources:
- Organization Console: https://console.cloud.google.com/iam-admin/settings
- Workspace Admin: https://admin.google.com  
- API Credentials: https://console.cloud.google.com/apis/credentials

🎉 **Your organization is ready for enterprise SSO!**
EOF

print_header "Setup Complete!"
print_status "✅ Google Cloud Organization created for $DOMAIN"
print_status "✅ SSO project and credentials configured"
print_status "✅ Test file ready with your Client ID"
print_status "📄 Summary saved to: organization-summary.md"

echo ""
print_header "🚀 Ready to Test SSO!"
print_status "Run this command to start testing:"
print_status "python3 -m http.server 8000"
print_status "Then open: http://localhost:8000/sso-test.html"

echo ""
print_status "🎉 Your $DOMAIN organization is ready for SSO!"
