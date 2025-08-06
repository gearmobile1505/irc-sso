# Fix OAuth Domain Mismatch Error

## Step 1: Find Your Current Domain

**What URL are you accessing when you get the error?**

Check your browser address bar - it should be one of these:
- `https://something-random-123456.netlify.app` 
- `https://sso.inellasrestorationcenter.org`
- Or a different Netlify URL

## Step 2: Update Google Cloud Console

1. **Go to:** https://console.cloud.google.com/apis/credentials
2. **Find OAuth client:** `850392671142-a301cdnl63s9tdadd6eo2qj2tc4gbmgm.apps.googleusercontent.com`
3. **Click the edit (pencil) icon**

## Step 3: Add Your Domain to Authorized JavaScript Origins

In the "Authorized JavaScript origins" section, add these URLs:

### If using Netlify URL (like `https://abc123.netlify.app`):
```
https://your-actual-netlify-url.netlify.app
```

### If using custom domain:
```
https://sso.inellasrestorationcenter.org
```

### Add both for safety:
```
https://your-actual-netlify-url.netlify.app
https://sso.inellasrestorationcenter.org
```

## Step 4: Save and Test

1. **Click "Save"** in Google Cloud Console
2. **Wait 1-2 minutes** for changes to propagate
3. **Clear browser cache** or use incognito mode
4. **Try signing in again**

## Step 5: If Still Not Working

Try these troubleshooting steps:

### Check if domain matches exactly:
- No trailing slashes (/)
- Correct https:// prefix
- Exact subdomain spelling

### Clear browser data:
- Clear cookies and cache
- Try incognito/private mode
- Try different browser

### Verify OAuth client status:
- Make sure OAuth client is not disabled
- Check for any error messages in Google Cloud Console

---

## Quick Fix Commands

### To find your Netlify URL:
1. Go to netlify.com dashboard
2. Find your site
3. Copy the URL (usually ends in .netlify.app)

### Common Netlify URL formats:
- `https://amazing-name-123456.netlify.app`
- `https://irc-sso.netlify.app` 
- `https://inellas-sso.netlify.app`

**IMPORTANT:** Use the EXACT URL from your browser address bar!
