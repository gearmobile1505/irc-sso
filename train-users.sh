#!/bin/bash

# User Training and Verification Script
# Run this to verify each user can access SSO successfully

echo "🔐 SSO User Training & Verification"
echo "=================================="
echo ""

# Check if server is running
if ! pgrep -f "http.server" > /dev/null; then
    echo "⚠️  Starting test server..."
    python3 -m http.server 8080 --directory . &
    sleep 2
    echo "✅ Test server started on http://localhost:8080"
else
    echo "✅ Test server already running"
fi

echo ""
echo "📋 User Training Checklist:"
echo ""
echo "1. 📧 Send user the welcome email (see USER-SSO-SETUP-GUIDE.md)"
echo "2. 🧪 Have user test SSO access:"
echo "   → Open: http://localhost:8080/sso-test.html"
echo "   → Use: their @inellasrestorationcenter.org account"
echo "   → Verify: ✅ SSO Authentication Successful message"
echo ""
echo "3. ✅ Verify user understands:"
echo "   → Only @inellasrestorationcenter.org accounts work"
echo "   → Personal Gmail accounts will be rejected"
echo "   → Sign out of personal accounts if multiple Google accounts"
echo ""
echo "4. 📝 Mark user as trained in your tracking system"
echo ""

# User verification loop
while true; do
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    read -p "👤 Enter user email to verify (or 'quit' to exit): " user_email
    
    if [ "$user_email" = "quit" ]; then
        echo "👋 Training session complete!"
        break
    fi
    
    if [[ "$user_email" == *"@inellasrestorationcenter.org" ]]; then
        echo "✅ Valid domain: $user_email"
        echo ""
        echo "📋 Verification steps for $user_email:"
        echo "1. Have them open: http://localhost:8080/sso-test.html"
        echo "2. Click 'Sign in with Google'"
        echo "3. Select their $user_email account"
        echo "4. Verify success message appears"
        echo ""
        
        read -p "Did $user_email successfully authenticate? (y/n): " success
        if [ "$success" = "y" ]; then
            echo "🎉 $user_email - SSO VERIFIED ✅"
            echo "   User is ready for production SSO"
        else
            echo "❌ $user_email - NEEDS HELP"
            echo "   Troubleshooting:"
            echo "   → Check if they selected correct account"
            echo "   → Verify account is active in Google Workspace"
            echo "   → Try incognito mode if multiple Google accounts"
        fi
    else
        echo "❌ Invalid domain: $user_email"
        echo "   Must be @inellasrestorationcenter.org"
    fi
    echo ""
done

echo ""
echo "📊 Training Summary:"
echo "   Total users to train: 15"
echo "   Training resource: USER-SSO-SETUP-GUIDE.md"
echo "   Admin guide: ADMIN-DEPLOYMENT-CHECKLIST.md"
echo ""
echo "🎯 Next Steps:"
echo "1. Continue training remaining users"
echo "2. Deploy SSO to first production application"
echo "3. Monitor for any access issues"
echo "4. Update OAuth client with production URLs"
echo ""
echo "📞 Support: Keep this test server running for user verification"
echo "   To stop: pkill -f http.server"
