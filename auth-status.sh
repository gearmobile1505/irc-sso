#!/bin/bash
# Check authentication status

echo "🔍 Authentication Status Check"
echo "=============================="

echo ""
echo "📋 Current gcloud configuration:"
gcloud config list

echo ""
echo "👤 Authenticated accounts:"
gcloud auth list

echo ""
echo "🔑 Application Default Credentials:"
if [ -f "$HOME/.config/gcloud/application_default_credentials.json" ]; then
    echo "✅ ADC configured"
else
    echo "❌ ADC not set up - run 'gcloud auth application-default login'"
fi

echo ""
echo "🏢 Organization access:"
gcloud organizations list 2>/dev/null || echo "❌ No organization access"

echo ""
echo "📁 Project access:"
gcloud projects list --limit=5 2>/dev/null || echo "❌ Limited project access"
