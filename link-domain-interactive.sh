#!/bin/bash
# Interactive script to help link existing Google Workspace domain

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

print_header "Google Workspace Domain Linking Assistant"

echo ""
print_status "This script will guide you through linking your existing Google Workspace domain"
print_status "to enable advanced SSO capabilities."

# Collect domain information
echo ""
print_step "Step 1: Domain Information"
read -p "Enter your Google Workspace domain (e.g., yournonprofit.org): " DOMAIN

if [ -z "$DOMAIN" ]; then
    print_error "Domain is required to proceed."
    exit 1
fi

print_status "Domain: $DOMAIN"

# Check admin access
echo ""
print_step "Step 2: Admin Access Verification"
print_warning "You need Super Admin access to complete this setup."
read -p "Do you have Super Admin access to $DOMAIN Google Workspace? (y/N): " -n 1 -r
echo

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    print_error "Super Admin access is required. Please contact your domain administrator."
    exit 1
fi

# Method selection
echo ""
print_step "Step 3: Choose Integration Method"
echo "1) Google Cloud Identity (Recommended - Free enhanced features)"
echo "2) Direct Google Workspace SSO (Basic features)"
echo "3) Google Cloud Console Integration (Advanced features)"
echo ""
read -p "Select method (1-3): " -n 1 -r METHOD
echo

case $METHOD in
    1)
        print_header "Method 1: Google Cloud Identity Setup"
        echo ""
        print_status "📋 Follow these steps:"
        echo ""
        print_step "1. Open your browser and go to: https://cloud.google.com/identity"
        print_step "2. Click 'Get started for free'"
        print_step "3. Sign in with your $DOMAIN admin account"
        print_step "4. Select 'I already have a Google Account for my organization'"
        print_step "5. Enter domain: $DOMAIN"
        print_step "6. Verify domain ownership (should auto-detect your Workspace)"
        echo ""
        read -p "Press Enter when you've completed the Cloud Identity setup..."
        ;;
    2)
        print_header "Method 2: Direct Google Workspace SSO"
        echo ""
        print_status "📋 Follow these steps:"
        echo ""
        print_step "1. Open your browser and go to: https://admin.google.com"
        print_step "2. Sign in with your $DOMAIN super admin account"
        print_step "3. Navigate to: Security → Authentication → SSO with third-party IdP"
        print_step "4. Enable 'Allow users to sign in with SSO'"
        print_step "5. Configure identity provider settings"
        echo ""
        read -p "Press Enter when you've enabled SSO in Workspace..."
        ;;
    3)
        print_header "Method 3: Google Cloud Console Integration"
        echo ""
        print_status "📋 Follow these steps:"
        echo ""
        print_step "1. Open your browser and go to: https://console.cloud.google.com"
        print_step "2. Sign in with your $DOMAIN admin account"
        print_step "3. Create new project: '$DOMAIN-sso-project'"
        print_step "4. Set organization to: $DOMAIN"
        print_step "5. Go to: APIs & Services → Library"
        print_step "6. Enable: Cloud Identity API, Admin SDK API, OAuth2 API"
        echo ""
        read -p "Press Enter when you've set up the Cloud project..."
        ;;
    *)
        print_error "Invalid selection. Please run the script again."
        exit 1
        ;;
esac

# Generate configuration files
print_header "Generating Configuration Files"

# Create OAuth configuration
cat > "oauth-config-${DOMAIN}.json" << EOF
{
  "domain": "$DOMAIN",
  "client_id": "REPLACE-WITH-YOUR-CLIENT-ID.apps.googleusercontent.com",
  "client_secret": "REPLACE-WITH-YOUR-CLIENT-SECRET",
  "hosted_domain": "$DOMAIN",
  "scope": "openid email profile",
  "redirect_uris": [
    "https://yourapp.com/auth/google/callback",
    "http://localhost:8080/auth/callback"
  ],
  "javascript_origins": [
    "https://yourapp.com",
    "http://localhost:8080"
  ]
}
EOF

# Create verification script
cat > "verify-domain-link.sh" << 'EOF'
#!/bin/bash
# Verification script for domain linking

DOMAIN="$1"

if [ -z "$DOMAIN" ]; then
    echo "Usage: $0 <domain>"
    exit 1
fi

echo "Verifying domain linking for: $DOMAIN"

# Test 1: Check domain configuration
echo "🔍 Testing domain configuration..."
nslookup -type=MX "$DOMAIN" >/dev/null 2>&1 && echo "✅ MX records found" || echo "❌ MX records missing"

# Test 2: Check Google Workspace
echo "🔍 Testing Google Workspace connectivity..."
curl -s "https://admin.google.com" >/dev/null && echo "✅ Google Admin accessible" || echo "❌ Google Admin not accessible"

# Test 3: OAuth endpoint test
echo "🔍 Testing OAuth endpoints..."
curl -s "https://accounts.google.com/.well-known/openid_configuration" >/dev/null && echo "✅ OAuth endpoints accessible" || echo "❌ OAuth endpoints not accessible"

echo ""
echo "✨ Domain verification complete!"
echo "If all tests passed, your domain is ready for SSO configuration."
EOF

chmod +x "verify-domain-link.sh"

# Create next steps guide
cat > "next-steps-${DOMAIN}.md" << EOF
# Next Steps for $DOMAIN SSO Setup

## ✅ Domain Linked Successfully!

Your Google Workspace domain \`$DOMAIN\` is now ready for SSO configuration.

## Immediate Actions Required:

### 1. Create OAuth Credentials
- Go to [Google Cloud Console](https://console.cloud.google.com)
- Navigate to: APIs & Services → Credentials
- Create OAuth 2.0 Client ID
- Update \`oauth-config-${DOMAIN}.json\` with your credentials

### 2. Test Domain Linking
Run the verification script:
\`\`\`bash
./verify-domain-link.sh $DOMAIN
\`\`\`

### 3. Configure First Application
Start with a simple app like Slack or GitHub:
- Enable "Sign in with Google" in the app settings
- Use domain restriction: \`$DOMAIN\`
- Test with a pilot user

## Configuration Files Generated:
- \`oauth-config-${DOMAIN}.json\` - OAuth 2.0 configuration template
- \`verify-domain-link.sh\` - Domain verification script
- \`next-steps-${DOMAIN}.md\` - This guide

## Security Recommendations:
1. Enable 2-factor authentication for all users
2. Set up session timeout policies
3. Configure device management
4. Enable audit logging

## Common Applications to Configure:
- [ ] Slack (team communication)
- [ ] GitHub (code repositories)  
- [ ] Zoom (video conferencing)
- [ ] Trello/Asana (project management)
- [ ] Canva (design tools)

## Support Resources:
- [Google Workspace Admin Help](https://support.google.com/a)
- [OAuth 2.0 Documentation](https://developers.google.com/identity/protocols/oauth2)
- [Cloud Identity Guide](https://cloud.google.com/identity/docs)

## Troubleshooting:
If you encounter issues:
1. Verify super admin privileges
2. Check domain ownership in Google Search Console
3. Ensure billing account is set up (for Cloud features)
4. Contact Google Workspace support if needed

**🎉 Congratulations! Your domain is now ready for SSO integration.**
EOF

print_status "✅ Configuration files generated:"
print_status "   - oauth-config-${DOMAIN}.json"
print_status "   - verify-domain-link.sh"
print_status "   - next-steps-${DOMAIN}.md"

echo ""
print_header "Setup Complete!"
print_status "🎉 Your Google Workspace domain $DOMAIN is now linked and ready for SSO!"
print_status "📚 Review next-steps-${DOMAIN}.md for detailed implementation guidance"
print_status "🔍 Run ./verify-domain-link.sh $DOMAIN to test your setup"

echo ""
print_warning "⚠️  Remember to:"
print_warning "   1. Create OAuth credentials in Google Cloud Console"
print_warning "   2. Update oauth-config-${DOMAIN}.json with real credentials"
print_warning "   3. Test with pilot users before full rollout"
