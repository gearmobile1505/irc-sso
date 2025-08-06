#!/bin/bash
# Google SSO Configuration Script for Nonprofit Organization

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_header() {
    echo -e "${BLUE}=== $1 ===${NC}"
}

print_header "Google SSO Setup for Nonprofit Organization"

# Check if user has admin access
print_status "This script will help you configure Google SSO for your nonprofit organization"
print_status "You'll need Google Workspace admin access to complete this setup"

echo ""
print_warning "Prerequisites:"
print_warning "1. Google Workspace admin account access"
print_warning "2. Domain ownership verification"
print_warning "3. List of applications that need SSO integration"

echo ""
read -p "Do you have Google Workspace admin access? (y/N): " -n 1 -r
echo

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    print_warning "Please contact your Google Workspace admin to proceed with SSO setup."
    exit 1
fi

# Collect domain information
echo ""
print_status "Domain Configuration"
read -p "Enter your nonprofit domain (e.g., yournonprofit.org): " DOMAIN

if [ -z "$DOMAIN" ]; then
    print_warning "Domain is required for SSO configuration."
    exit 1
fi

# Generate configuration files
print_status "Generating configuration files for domain: $DOMAIN"

# Create OAuth configuration template
cat > oauth_config.json << EOF
{
  "client_id": "your-client-id.apps.googleusercontent.com",
  "client_secret": "your-client-secret",
  "hosted_domain": "$DOMAIN",
  "scope": "openid email profile",
  "redirect_uris": [
    "https://yourapp.com/auth/google/callback"
  ],
  "javascript_origins": [
    "https://yourapp.com"
  ]
}
EOF

# Create SAML configuration template
cat > saml_config.xml << EOF
<?xml version="1.0" encoding="UTF-8"?>
<saml:EntityDescriptor xmlns:saml="urn:oasis:names:tc:SAML:2.0:metadata"
                       entityID="https://accounts.google.com/o/saml2?idpid=YOUR_IDP_ID">
  <saml:IDPSSODescriptor WantAuthnRequestsSigned="false"
                         protocolSupportEnumeration="urn:oasis:names:tc:SAML:2.0:protocol">
    <saml:KeyDescriptor use="signing">
      <!-- Google SAML Certificate -->
    </saml:KeyDescriptor>
    <saml:SingleSignOnService Binding="urn:oasis:names:tc:SAML:2.0:bindings:HTTP-Redirect"
                              Location="https://accounts.google.com/o/saml2/idp?idpid=YOUR_IDP_ID"/>
  </saml:IDPSSODescriptor>
</saml:EntityDescriptor>
EOF

# Create application checklist
cat > application_checklist.md << EOF
# SSO Application Integration Checklist

## Domain: $DOMAIN

### High Priority Applications
- [ ] Email clients (if using third-party)
- [ ] Slack/Discord (team communication)
- [ ] GitHub (code repositories)
- [ ] Zoom (video conferencing)
- [ ] Google Drive (file sharing)

### Medium Priority Applications
- [ ] Trello/Asana (project management)
- [ ] Canva (design tools)
- [ ] Dropbox (file storage)
- [ ] Office 365 (if using)
- [ ] CRM tools

### Low Priority Applications
- [ ] Social media management tools
- [ ] Marketing platforms
- [ ] Analytics tools
- [ ] Custom web applications

## Configuration Steps for Each App:
1. Access application admin panel
2. Navigate to Authentication/SSO settings
3. Select "Sign in with Google" or "SAML SSO"
4. Enter domain: $DOMAIN
5. Test with pilot user
6. Roll out to all users
7. Document process for users

## Notes:
- Always test SSO with a pilot user first
- Keep traditional login as backup during transition
- Document any app-specific configuration requirements
EOF

print_status "✅ Configuration files generated:"
print_status "   - oauth_config.json (OAuth 2.0 template)"
print_status "   - saml_config.xml (SAML configuration template)"
print_status "   - application_checklist.md (Integration checklist)"

echo ""
print_header "Next Steps"
print_status "1. Open Google Admin Console: https://admin.google.com"
print_status "2. Navigate to Security → Authentication"
print_status "3. Configure SSO settings using the generated templates"
print_status "4. Use application_checklist.md to integrate your apps"
print_status "5. Test SSO with pilot users before full rollout"

echo ""
print_status "🎉 Google SSO setup templates created successfully!"
print_status "Review the generated files and follow the next steps to complete your SSO implementation."
