# Google SSO Setup for Nonprofit Organization

## Overview
This directory contains configuration and documentation for setting up Single Sign-On (SSO) using Google Workspace for your nonprofit organization.

## Current Setup
- **Organization**: Nonprofit with Google Workspace
- **Users**: 20 users with domain-branded emails
- **Goal**: Enable SSO for Google email accounts across all applications

## Implementation Steps

### 1. Link Your Existing Google Workspace Domain
- [ ] **Run the interactive setup**: `./link-domain-interactive.sh`
- [ ] Choose integration method (Cloud Identity recommended)
- [ ] Verify domain ownership and admin access
- [ ] Generate configuration files

### 2. Google Workspace Configuration
- [ ] Access Google Admin Console
- [ ] Configure authentication policies
- [ ] Enable domain-wide delegation
- [ ] Test SSO functionality

### 2. Application Integration
- [ ] Identify current SaaS applications
- [ ] Configure Google SSO for each app
- [ ] Test user authentication flow
- [ ] Document login procedures

### 3. Security Configuration
- [ ] Enforce 2-factor authentication
- [ ] Set session timeout policies
- [ ] Configure device management
- [ ] Implement access logging

## Quick Links
- [Google Admin Console](https://admin.google.com)
- [Google Cloud Identity](https://cloud.google.com/identity)
- [Google Cloud Console](https://console.cloud.google.com)
- [OAuth 2.0 Documentation](https://developers.google.com/identity/protocols/oauth2)

## Setup Files
- `link-domain-interactive.sh` - Interactive domain linking script
- `link-workspace-domain.md` - Detailed domain linking guide
- `setup-google-sso.sh` - General SSO setup script

## Support
For technical assistance with SSO setup, refer to the configuration files in this directory.
