# 🔐 SSO Setup Guide for Inellas Restoration Center Users

## Quick Start - For End Users (5 minutes)

### What is SSO?
Single Sign-On (SSO) allows you to use your **@inellasrestorationcenter.org** Google account to sign into company applications securely, without needing separate passwords.

### ✅ Requirements
- You must have an **@inellasrestorationcenter.org** Google account
- Your account must be active in Google Workspace
- You'll need a modern web browser (Chrome, Firefox, Safari, Edge)

---

## 🚀 For Application Users

### When you encounter an SSO login:

1. **Click "Sign in with Google"** button
2. **Choose your @inellasrestorationcenter.org account**
3. **Authorize the application** if prompted
4. **You're signed in!** 🎉

### ⚠️ Important Notes:
- ✅ **Only @inellasrestorationcenter.org emails work**
- ❌ **Personal Gmail accounts will be rejected**
- 🔄 **Sign out of personal Google accounts first** if you have multiple accounts

---

## 🛠️ For Developers/Admins

### OAuth Client Configuration
```javascript
// Use this Client ID in your applications:
const CLIENT_ID = "850392671142-a301cdnl63s9tdadd6eo2qj2tc4gbmgm.apps.googleusercontent.com";

// Domain restriction (automatic):
const ALLOWED_DOMAIN = "inellasrestorationcenter.org";
```

### HTML Integration Example:
```html
<!-- Google Sign-In Configuration -->
<div id="g_id_onload"
     data-client_id="850392671142-a301cdnl63s9tdadd6eo2qj2tc4gbmgm.apps.googleusercontent.com"
     data-callback="handleCredentialResponse"
     data-hosted_domain="inellasrestorationcenter.org"
     data-auto_prompt="false">
</div>

<!-- Sign-In Button -->
<div class="g_id_signin" 
     data-type="standard" 
     data-size="large" 
     data-theme="outline" 
     data-text="sign_in_with">
</div>
```

### JavaScript Handler:
```javascript
function handleCredentialResponse(response) {
    const payload = JSON.parse(atob(response.credential.split('.')[1]));
    
    // Verify domain
    if (payload.hd === 'inellasrestorationcenter.org') {
        // User authenticated successfully
        console.log('Welcome:', payload.name);
        console.log('Email:', payload.email);
        // Proceed with application login
    } else {
        // Reject unauthorized domains
        alert('Please use your @inellasrestorationcenter.org account');
    }
}
```

---

## 📧 User Communication Template

### Email Template for Your 15 Users:

**Subject: New Single Sign-On (SSO) Access for Company Applications**

Hi Team,

We've implemented Single Sign-On (SSO) for secure access to company applications.

**What this means for you:**
- Use your **@inellasrestorationcenter.org** Google account to sign into company apps
- No more remembering separate passwords
- More secure access to company resources

**How to use it:**
1. When you see a "Sign in with Google" button, click it
2. Choose your **@inellasrestorationcenter.org** account
3. You're logged in!

**Important:**
- ✅ Only works with @inellasrestorationcenter.org accounts
- ❌ Personal Gmail accounts won't work
- 💡 Sign out of personal accounts first if you have multiple Google accounts open

If you have questions, contact IT support.

Best regards,
IT Team

---

## 🔧 Technical Setup for New Applications

### For Internal Applications:

1. **Include Google Sign-In Library:**
```html
<script src="https://accounts.google.com/gsi/client" async defer></script>
```

2. **Use Shared Client ID:**
   - Client ID: `850392671142-a301cdnl63s9tdadd6eo2qj2tc4gbmgm.apps.googleusercontent.com`
   - Domain: `inellasrestorationcenter.org`

3. **Authorized Origins:**
   Add your application URLs to the OAuth client in Google Cloud Console:
   - `https://yourdomain.com`
   - `http://localhost:3000` (for development)

### For External/Third-Party Applications:

Some applications may need their own OAuth client. Contact IT to:
1. Create application-specific OAuth client
2. Configure domain restrictions
3. Set up proper redirect URLs

---

## 🎯 User Training Checklist

### Share with all 15 users:

- [ ] **Email notification** about new SSO system
- [ ] **Test access** to first SSO-enabled application
- [ ] **Verify** they can distinguish work vs personal Google accounts
- [ ] **Troubleshoot** any multi-account issues
- [ ] **Document** which applications now use SSO

### Common User Issues:

1. **"Wrong account selected"**
   - Solution: Sign out of personal Google accounts first

2. **"Access denied"**
   - Verify they're using @inellasrestorationcenter.org email
   - Check if account is active in Google Workspace

3. **"Multiple Google accounts"**
   - Use incognito mode for work accounts
   - Or sign out of personal accounts before SSO

---

## 📊 Monitoring & Management

### Track SSO Usage:
- Monitor Google Cloud Console → IAM & Admin → Service Accounts
- Check OAuth consent screen analytics
- Review application access logs

### Add New Users:
1. Ensure they have @inellasrestorationcenter.org Google account
2. Add to Google Workspace if needed
3. Test SSO access
4. No additional OAuth configuration needed

### Remove Users:
1. Disable Google Workspace account
2. Access automatically revoked
3. No OAuth client changes needed

---

## 🔐 Security Benefits

✅ **Single credential management**
✅ **Domain-restricted access**
✅ **Google's security infrastructure**
✅ **Centralized user management**
✅ **Audit trail through Google Admin**
✅ **Multi-factor authentication support**

---

## 📞 Support Information

**For Users:**
- IT Help Desk: [your-helpdesk@inellasrestorationcenter.org]
- Quick Test: http://localhost:8080/sso-test.html

**For Developers:**
- OAuth Client ID: `850392671142-a301cdnl63s9tdadd6eo2qj2tc4gbmgm.apps.googleusercontent.com`
- Google Cloud Project: `inellas-sso-project`
- Domain: `inellasrestorationcenter.org`

**Google Cloud Console Access:**
- Project: https://console.cloud.google.com/apis/credentials?project=inellas-sso-project
- Manage users: https://admin.google.com
