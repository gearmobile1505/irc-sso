#!/bin/bash
# Set up OAuth client for SSO testing

echo "🔐 OAuth Client Setup for SSO Testing"
echo "====================================="

echo ""
echo "Since service account keys are disabled, we'll use OAuth for SSO testing."
echo ""
echo "📋 Steps to create OAuth client:"
echo "1. Go to: https://console.cloud.google.com/apis/credentials?project=inellas-sso-project"
echo "2. Click 'Create Credentials' → 'OAuth client ID'"
echo "3. Application type: 'Web application'"
echo "4. Name: 'Inellas SSO Test Client'"
echo "5. Authorized JavaScript origins: 'http://localhost:8000'"
echo "6. Click 'Create'"

echo ""
read -p "Enter your OAuth Client ID: " CLIENT_ID

if [ ! -z "$CLIENT_ID" ]; then
    # Update the SSO test file if it exists
    if [ -f "sso-test.html" ]; then
        sed -i.bak "s/YOUR_CLIENT_ID/$CLIENT_ID/g" sso-test.html
        echo "✅ Updated sso-test.html with your Client ID"
    else
        echo "⚠️ sso-test.html not found - creating it now..."
        
        # Create the SSO test file
        cat > sso-test.html << 'EOL'
<!DOCTYPE html>
<html>
<head>
    <title>SSO Test - Inellas Restoration Center</title>
    <script src="https://accounts.google.com/gsi/client" async defer></script>
    <style>
        body { font-family: Arial, sans-serif; max-width: 800px; margin: 50px auto; padding: 20px; background-color: #f5f5f5; }
        .container { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h1 { color: #4285f4; text-align: center; }
        .g_id_signin { margin: 20px auto; text-align: center; }
        #result { margin-top: 20px; padding: 15px; border-radius: 5px; }
        .success { background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .error { background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
        .instructions { background-color: #e9ecef; padding: 15px; border-radius: 5px; margin: 20px 0; }
    </style>
</head>
<body>
    <div class="container">
        <h1>🔐 Google SSO Test</h1>
        <h2>Inellas Restoration Center</h2>
        
        <div class="instructions">
            <h3>📋 Testing SSO for:</h3>
            <p><strong>Domain:</strong> inellasrestorationcenter.org</p>
            <p><strong>Expected User:</strong> @inellasrestorationcenter.org email</p>
            <p><strong>Project:</strong> inellas-sso-project</p>
        </div>
        
        <div id="g_id_onload"
             data-client_id="YOUR_CLIENT_ID.apps.googleusercontent.com"
             data-callback="handleCredentialResponse"
             data-hosted_domain="inellasrestorationcenter.org"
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
            try {
                const responsePayload = decodeJwtResponse(response.credential);
                const resultDiv = document.getElementById('result');
                
                console.log("SSO Response:", responsePayload);
                
                if (responsePayload.hd === 'inellasrestorationcenter.org') {
                    resultDiv.className = 'success';
                    resultDiv.innerHTML = 
                        `<h2>✅ SSO Authentication Successful!</h2>
                         <p><strong>Welcome:</strong> ${responsePayload.name}</p>
                         <p><strong>Email:</strong> ${responsePayload.email}</p>
                         <p><strong>Domain:</strong> ${responsePayload.hd}</p>
                         <p><strong>User ID:</strong> ${responsePayload.sub}</p>
                         <hr>
                         <h3>🎉 SSO is working correctly!</h3>
                         <p>Users can now sign into applications using their @inellasrestorationcenter.org Google accounts without 2FA requirements.</p>`;
                } else {
                    resultDiv.className = 'error';
                    resultDiv.innerHTML = 
                        `<h2>❌ Access Denied</h2>
                         <p><strong>Reason:</strong> Must use @inellasrestorationcenter.org email</p>
                         <p><strong>Your domain:</strong> ${responsePayload.hd || 'No domain detected'}</p>
                         <p><strong>Expected:</strong> inellasrestorationcenter.org</p>`;
                }
            } catch (error) {
                console.error("Error:", error);
                document.getElementById('result').innerHTML = 
                    `<div class="error"><h2>❌ Error</h2><p>${error.message}</p></div>`;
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
EOL
        
        # Now update it with the client ID
        sed -i.bak "s/YOUR_CLIENT_ID/$CLIENT_ID/g" sso-test.html
        echo "✅ Created and updated sso-test.html with your Client ID"
    fi
    
    echo "✅ OAuth Client ID saved: $CLIENT_ID"
    echo ""
    echo "🚀 Ready to test SSO!"
    echo "Run: python3 -m http.server 8000"
    echo "Then open: http://localhost:8000/sso-test.html"
fi
