#!/bin/bash

# Simple startup script for the auth webhook
echo "🚀 Starting Hasura Auth Webhook..."

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    npm install
fi

echo "🔐 Auth webhook will be available at http://localhost:3001/auth"
echo "💡 Use x-user-id header to set the user ID for testing"
echo ""

# Start the server
node auth-webhook.js
