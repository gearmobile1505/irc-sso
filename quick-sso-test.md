# Quick Google SSO Test for inellasrestorationcenter.org

## 🎯 Goal: Test Google Native SSO Without 2FA

Since you want to test with your existing `@inellasrestorationcenter.org` account without enabling 2FA, here's the quickest path:

## Method 1: Simple Web App Test (5 minutes)

### Step 1: Create a Test HTML Page
Let's create a simple test page to verify Google SSO works:

```html
<!DOCTYPE html>
<html>
<head>
    <title>SSO Test - Inellas Restoration Center</title>
    <script src="https://accounts.google.com/gsi/client" async defer></script>
</head>
<body>
    <h1>Google SSO Test</h1>
    <div id="g_id_onload"
         data-client_id="YOUR_CLIENT_ID.apps.googleusercontent.com"
         data-callback="handleCredentialResponse"
         data-auto_prompt="false">
    </div>
    <div class="g_id_signin" data-type="standard"></div>
    
    <script>
        function handleCredentialResponse(response) {
            // Decode the JWT token
            const responsePayload = decodeJwtResponse(response.credential);
            
            console.log("ID: " + responsePayload.sub);
            console.log('Full Name: ' + responsePayload.name);
            console.log('Email: ' + responsePayload.email);
            console.log('Domain: ' + responsePayload.hd);
            
            // Check if user is from correct domain
            if (responsePayload.hd === 'inellasrestorationcenter.org') {
                document.getElementById('result').innerHTML = 
                    `<h2>✅ SSO Success!</h2>
                     <p>Welcome ${responsePayload.name}</p>
                     <p>Email: ${responsePayload.email}</p>
                     <p>Domain: ${responsePayload.hd}</p>`;
            } else {
                document.getElementById('result').innerHTML = 
                    `<h2>❌ Access Denied</h2>
                     <p>Must use @inellasrestorationcenter.org email</p>`;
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
    
    <div id="result"></div>
</body>
</html>
```

### Step 2: Get OAuth Client ID (2 minutes)
1. **Go to**: [console.cloud.google.com](https://console.cloud.google.com)
2. **Sign in** with your `@inellasrestorationcenter.org` account
3. **Create new project**: `inellas-sso-test`
4. **Enable APIs**: APIs & Services → Library → Search "Google Identity" → Enable
5. **Create credentials**: APIs & Services → Credentials → Create OAuth 2.0 Client ID
   - Application type: **Web application**
   - Name: `Inellas SSO Test`
   - Authorized JavaScript origins: `http://localhost:8000`

### Step 3: Test Immediately
1. **Replace `YOUR_CLIENT_ID`** in the HTML with your actual client ID
2. **Save as `sso-test.html`**
3. **Run local server**: `python3 -m http.server 8000`
4. **Open**: `http://localhost:8000/sso-test.html`
5. **Click "Sign in with Google"**
6. **Use your `@inellasrestorationcenter.org` account**

## Method 2: Even Simpler - Use Existing Apps (1 minute)

### Test with GitHub (if you use it):
1. **Go to**: GitHub → Settings → Account → Security
2. **Look for "Sign in with Google"** option
3. **If available, enable it**
4. **Test by logging out and signing back in**

### Test with Slack (if your team uses it):
1. **Go to your Slack workspace**
2. **Admin settings → Authentication**
3. **Enable "Sign in with Google"**
4. **Set domain to**: `inellasrestorationcenter.org`

## Method 3: Quick Google Admin Check

Since you have admin access, let's verify current SSO settings:

1. **Go to**: [admin.google.com](https://admin.google.com)
2. **Navigate to**: Security → Authentication
3. **Check current settings**:
   - Look for "Allow users to sign in with their Google Account"
   - Check if "2-Step Verification" is enforced (you can disable for testing)

## What to Expect:

✅ **Success scenario**: 
- Click "Sign in with Google"
- Redirected to Google login
- Enter your `@inellasrestorationcenter.org` credentials
- Get redirected back to the app, logged in

❌ **If it doesn't work**:
- Check if 2FA is enforced in admin settings
- Verify OAuth client is configured correctly
- Ensure domain restrictions are set properly

## Configuration for Your Domain:

```json
{
  "domain": "inellasrestorationcenter.org",
  "hosted_domain": "inellasrestorationcenter.org",
  "scope": "openid email profile"
}
```

Would you like me to help you with any of these methods? The HTML test page is probably the quickest way to verify everything works!
