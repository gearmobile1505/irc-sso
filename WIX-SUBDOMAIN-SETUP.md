# 🌐 Setting Up SSO Subdomain with Wix Domain

## 🎯 Goal: Create `sso.inellasrestorationcenter.org` for Free

Since you own `inellasrestorationcenter.org` through Wix, you can create a subdomain that points to your Netlify SSO portal.

---

## 🚀 Step-by-Step Setup (15 minutes)

### Step 1: Deploy to Netlify First
1. **Go to:** https://netlify.com
2. **Drag & drop** your `inellas-sso-portal` folder
3. **Note the URL:** `https://something-random-123.netlify.app`

### Step 2: Set Up Custom Domain in Netlify
1. **In Netlify Dashboard:**
   - Go to Site Settings → Domain Management
   - Click **"Add custom domain"**
   - Enter: `sso.inellasrestorationcenter.org`
   - Click **"Verify"**

2. **Netlify will show you DNS records** like:
   ```
   Type: CNAME
   Name: sso
   Value: something-random-123.netlify.app
   ```

### Step 3: Add DNS Record in Wix
1. **Log into Wix Dashboard**
2. **Go to:** Domains → DNS Records (or Domain Management)
3. **Add New Record:**
   - **Type:** CNAME
   - **Host/Name:** `sso`
   - **Points to:** `something-random-123.netlify.app`
   - **TTL:** 3600 (1 hour)

### Step 4: Wait for Propagation (15-60 minutes)
- DNS changes take time to propagate globally
- Test by visiting: `sso.inellasrestorationcenter.org`

---

## 🔧 Wix DNS Management Options

### Option A: Through Wix Dashboard
Most Wix plans allow custom DNS records:
1. **Premium Plans:** Full DNS control
2. **Business Plans:** Advanced DNS management
3. **Basic Plans:** Limited but usually includes CNAME

### Option B: If Wix Blocks Custom DNS
Some basic Wix plans restrict DNS. If blocked:
1. **Upgrade Wix plan** (usually $5-10/month)
2. **Use Cloudflare** (free DNS management)
3. **Transfer DNS** to a free service like Cloudflare

---

## 🌟 Alternative Free Options

### Option 1: Cloudflare DNS (Recommended if Wix blocks)
1. **Sign up:** https://cloudflare.com (free)
2. **Add your domain:** `inellasrestorationcenter.org`
3. **Change nameservers** in Wix to Cloudflare's
4. **Add CNAME record** in Cloudflare dashboard

### Option 2: Use Netlify Subdomain
Instead of custom domain, use Netlify's:
- **Custom Netlify URL:** `inellas-sso.netlify.app`
- **Professional looking** and works immediately
- **Free SSL certificate** included

---

## 📋 Complete Setup Checklist

### Phase 1: Deploy (5 minutes)
- [ ] Upload folder to Netlify
- [ ] Get Netlify URL
- [ ] Test SSO portal works

### Phase 2: Custom Domain (10 minutes)
- [ ] Add custom domain in Netlify
- [ ] Get DNS records from Netlify
- [ ] Add CNAME record in Wix
- [ ] Wait for DNS propagation

### Phase 3: Final Setup (5 minutes)
- [ ] Update Google Cloud OAuth authorized origins
- [ ] Test SSO works on custom domain
- [ ] Share new URL with team

---

## 🔐 Update OAuth Client

**Important:** After setting up the subdomain, update your OAuth client:

1. **Go to:** https://console.cloud.google.com/apis/credentials?project=inellas-sso-project
2. **Edit OAuth client:** `850392671142-a301cdnl63s9tdadd6eo2qj2tc4gbmgm.apps.googleusercontent.com`
3. **Add to "Authorized JavaScript origins":**
   ```
   https://sso.inellasrestorationcenter.org
   ```

---

## 📧 User Communication Update

Once subdomain is working, send this to your 15 users:

**Subject: Company SSO Portal - Easy Access**

Hi Team,

Your new single sign-on portal is ready:

🔗 **https://sso.inellasrestorationcenter.org**

**How to use:**
1. Bookmark the link above
2. Click "Sign in with Google"  
3. Use your @inellasrestorationcenter.org account
4. Access Gmail, Drive, Calendar, and more!

**Mobile users:** Add to home screen for app-like experience.

Questions? Reply to this email.

Best regards,
IT Team

---

## 💡 Professional Benefits

### ✅ **Professional appearance:**
- `sso.inellasrestorationcenter.org` vs `random-123.netlify.app`

### ✅ **Brand consistency:**
- Matches your main website domain

### ✅ **User trust:**
- Recognizable company domain

### ✅ **Easy to remember:**
- Simple, intuitive URL

---

## 🆘 Troubleshooting

### "DNS record not working"
- Wait longer (DNS can take up to 24 hours)
- Check TTL settings (lower = faster propagation)
- Use online DNS checker tools

### "Wix won't let me add CNAME"
- Check your Wix plan (may need premium)
- Contact Wix support
- Consider Cloudflare DNS transfer

### "SSL certificate issues"
- Netlify provides free SSL automatically
- May take 24 hours after DNS setup
- Force HTTPS in Netlify settings

---

## 📊 Cost Summary

| Component | Cost |
|-----------|------|
| Netlify hosting | Free |
| Custom subdomain | Free (uses existing domain) |
| SSL certificate | Free (Netlify provides) |
| DNS management | Free (through Wix) |
| **Total** | **$0/month** |

---

## 🎯 Quick Alternative

If DNS setup is problematic, you can use a **custom Netlify subdomain**:

1. **In Netlify:** Site Settings → Change site name
2. **Set to:** `inellas-sso` 
3. **URL becomes:** `https://inellas-sso.netlify.app`
4. **Still professional** and works immediately

This gives you a clean, professional URL without DNS complications!

Would you like me to help you through the Wix DNS setup process?
