# 🚀 SSO Deployment Checklist - Administrator Guide

## ✅ Pre-Deployment (Complete)

- [x] Google Cloud project created (`inellas-sso-project`)
- [x] OAuth client created (`850392671142-a301cdnl63s9tdadd6eo2qj2tc4gbmgm.apps.googleusercontent.com`)
- [x] Domain restriction configured (`inellasrestorationcenter.org`)
- [x] SSO testing completed and working
- [x] User documentation created

## 📋 Deployment Steps

### Step 1: Update OAuth Client for Production
1. **Go to Google Cloud Console:**
   https://console.cloud.google.com/apis/credentials?project=inellas-sso-project

2. **Edit OAuth Client:**
   - Click on: `850392671142-a301cdnl63s9tdadd6eo2qj2tc4gbmgm.apps.googleusercontent.com`
   - Add **Authorized JavaScript origins** for your production applications:
     ```
     https://yourdomain.com
     https://app.inellasrestorationcenter.org
     https://portal.inellasrestorationcenter.org
     (add all your application URLs)
     ```

### Step 2: Verify All 15 Users
- [ ] Confirm all users have @inellasrestorationcenter.org accounts
- [ ] Test 2-3 users can access SSO test page
- [ ] Verify users are active in Google Workspace Admin

### Step 3: Deploy to First Application
- [ ] Add SSO to your first internal application
- [ ] Test with 2-3 users
- [ ] Verify domain restriction works
- [ ] Document any issues

### Step 4: User Communication
- [ ] Send SSO announcement email (template provided)
- [ ] Schedule brief training session if needed
- [ ] Create internal FAQ/troubleshooting doc

### Step 5: Gradual Rollout
- [ ] Week 1: Deploy to 1 application, test with 5 users
- [ ] Week 2: Deploy to 2-3 applications, all users
- [ ] Week 3: Full deployment to remaining applications

## 🎯 User Onboarding Process

### For Each User:
1. **Send welcome email** with SSO instructions
2. **Test access** to one SSO application
3. **Verify** they understand work vs personal account difference
4. **Add to user list** (track who's been onboarded)

### Quick User Test:
```bash
# Share this with users for testing:
"Go to: http://localhost:8080/sso-test.html
Use your @inellasrestorationcenter.org account
Should see: ✅ SSO Authentication Successful!"
```

## 🔧 Technical Integration

### For New Applications:

1. **HTML Setup:**
```html
<script src="https://accounts.google.com/gsi/client" async defer></script>
<div id="g_id_onload"
     data-client_id="850392671142-a301cdnl63s9tdadd6eo2qj2tc4gbmgm.apps.googleusercontent.com"
     data-callback="handleCredentialResponse"
     data-hosted_domain="inellasrestorationcenter.org">
</div>
<div class="g_id_signin"></div>
```

2. **Domain Verification:**
```javascript
function handleCredentialResponse(response) {
    const payload = JSON.parse(atob(response.credential.split('.')[1]));
    if (payload.hd === 'inellasrestorationcenter.org') {
        // Authorized - proceed with login
        loginUser(payload);
    } else {
        // Unauthorized domain
        showError('Must use @inellasrestorationcenter.org account');
    }
}
```

## 📊 Monitoring & Maintenance

### Weekly Tasks:
- [ ] Check OAuth client usage in Google Cloud Console
- [ ] Review any user access issues
- [ ] Monitor for unauthorized access attempts

### Monthly Tasks:
- [ ] Audit active users in Google Workspace
- [ ] Review and update authorized application URLs
- [ ] Update user documentation if needed

### When Adding New Applications:
1. Update OAuth client authorized origins
2. Test SSO integration
3. Train users on new application
4. Update user documentation

## 🆘 Troubleshooting Guide

### Common Issues:

**"OAuth client was not found"**
- Check client ID is correct in application
- Verify OAuth client exists in Google Cloud Console

**"Access blocked: Authorization Error"**
- Add application URL to authorized origins
- Check domain spelling in application config

**User can't sign in:**
- Verify user has @inellasrestorationcenter.org account
- Check if user is active in Google Workspace
- Test if user has multiple Google accounts (use incognito)

**Domain restriction not working:**
- Verify `data-hosted_domain="inellasrestorationcenter.org"` is set
- Check JavaScript domain validation logic

## 📞 Emergency Contacts

**Google Workspace Admin:** https://admin.google.com
**Google Cloud Console:** https://console.cloud.google.com/apis/credentials?project=inellas-sso-project
**OAuth Client ID:** `850392671142-a301cdnl63s9tdadd6eo2qj2tc4gbmgm.apps.googleusercontent.com`

## 🎉 Success Metrics

### Target Goals:
- [ ] All 15 users successfully onboarded
- [ ] 90%+ of users prefer SSO over separate passwords
- [ ] Zero unauthorized domain access attempts
- [ ] <5 support tickets per month related to SSO

### Measure Success:
- User feedback surveys
- Support ticket reduction
- Login analytics from applications
- Security incident reduction
