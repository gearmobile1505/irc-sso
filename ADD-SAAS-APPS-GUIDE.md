# 🚀 How to Add More SaaS Applications to Your SSO Portal

## ✅ Currently Added
- Gmail, Drive, Calendar, Docs, Sheets (Google Workspace)
- Monday.com

## 🔧 Adding New Applications

### Step 1: Edit the SSO Portal
1. Open `/inellas-sso-portal/index.html`
2. Find the "Business Applications" section (around line 248)
3. Add new app buttons using this template:

```html
<a href="https://your-app-url.com" class="app-button">🔧 App Name</a>
```

### Step 2: Common SaaS Applications

#### Project Management
```html
<a href="https://inellasrestorationcenter.monday.com" class="app-button">🎯 Monday.com</a>
<a href="https://inellasrestorationcenter.atlassian.net" class="app-button">📋 Jira</a>
<a href="https://trello.com" class="app-button">📌 Trello</a>
<a href="https://app.asana.com" class="app-button">✅ Asana</a>
```

#### Communication
```html
<a href="https://inellasrestorationcenter.slack.com" class="app-button">💬 Slack</a>
<a href="https://teams.microsoft.com" class="app-button">🤝 Microsoft Teams</a>
<a href="https://zoom.us/signin" class="app-button">📹 Zoom</a>
```

#### Finance & Accounting
```html
<a href="https://qbo.intuit.com" class="app-button">💰 QuickBooks</a>
<a href="https://www.xero.com/us/" class="app-button">📊 Xero</a>
<a href="https://app.expensify.com" class="app-button">🧾 Expensify</a>
```

#### CRM & Sales
```html
<a href="https://inellasrestorationcenter.salesforce.com" class="app-button">🎯 Salesforce</a>
<a href="https://app.hubspot.com" class="app-button">🚀 HubSpot</a>
<a href="https://app.pipedrive.com" class="app-button">📈 Pipedrive</a>
```

#### File Storage & Collaboration
```html
<a href="https://www.dropbox.com" class="app-button">📦 Dropbox</a>
<a href="https://app.box.com" class="app-button">📁 Box</a>
<a href="https://onedrive.live.com" class="app-button">☁️ OneDrive</a>
```

#### Design & Development
```html
<a href="https://www.figma.com" class="app-button">🎨 Figma</a>
<a href="https://github.com" class="app-button">🐙 GitHub</a>
<a href="https://app.adobe.com" class="app-button">🔴 Adobe Creative Cloud</a>
```

### Step 3: Find Your Company-Specific URLs

**For Monday.com:**
- Generic: `https://monday.com`
- Company-specific: `https://inellasrestorationcenter.monday.com`

**For most SaaS apps:**
- Check your bookmarks or login emails
- Look for URLs like: `https://yourcompany.appname.com`
- Use the direct login page if no custom subdomain

### Step 4: Deploy Changes
After adding new apps:

```bash
git add inellas-sso-portal/index.html
git commit -m "Add new SaaS applications to SSO portal"
git push
```

Netlify will automatically deploy the updates in 1-2 minutes.

## 🎨 Customization Options

### Change App Icons
Replace the emoji with different ones:
- 🎯 📊 💼 🚀 ⚡ 🔧 📱 💻 📈 🎨 📋 💬

### Add Categories
Group apps by type:
```html
<h4 style="color: #7f8c8d; margin: 20px 0 10px 0;">📊 Project Management</h4>
<a href="https://monday.com" class="app-button">🎯 Monday.com</a>
<a href="https://trello.com" class="app-button">📌 Trello</a>

<h4 style="color: #7f8c8d; margin: 20px 0 10px 0;">💬 Communication</h4>
<a href="https://slack.com" class="app-button">💬 Slack</a>
```

### Custom Styling
To modify app button appearance, edit the `.app-button` CSS class (around line 180).

## 🔒 Security Considerations

### For Google Workspace Apps
✅ **Automatic SSO** - Users are already authenticated
✅ **Seamless experience** - No additional login required

### For Third-Party SaaS
⚠️ **Manual login** - Users will need to log into each SaaS separately
💡 **Future enhancement** - Can integrate SAML/OAuth for true SSO

### Best Practices
1. **Use HTTPS URLs only**
2. **Test each link** after adding
3. **Use company-specific URLs** when available
4. **Keep the list organized** and not too long

## 📝 Quick Template

Copy this template for easy app additions:

```html
<!-- [CATEGORY NAME] -->
<a href="https://your-app-url.com" class="app-button">🔧 App Name</a>
```

Your SSO portal is now ready to be the central hub for all your company's applications! 🚀
