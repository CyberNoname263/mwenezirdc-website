#!/bin/bash

# Mwenezi Rural District Council Website - Startup Script

echo "🏛️  Starting Mwenezi Rural District Council Website..."

# Navigate to the web app directory
cd apps/web

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    npm install --legacy-peer-deps
fi

# Check if .env exists, create from template if not
if [ ! -f ".env" ]; then
    echo "⚙️  Creating environment configuration..."
    cat > .env << EOF
# Database Configuration
# Leave empty to use mock data for demonstration
# DATABASE_URL=postgresql://username:password@hostname:5432/database?sslmode=require

# Google Maps API Key (Optional - for map functionality)
# NEXT_PUBLIC_GOOGLE_MAPS_API_KEY=your_google_maps_api_key_here

# Development Server Configuration
NODE_ENV=development
PORT=4000
EOF
    echo "✅ Environment file created with mock data configuration"
fi

# Start the development server
echo "🚀 Starting development server..."
echo "📍 Website will be available at: http://localhost:4000"
echo "🔧 Admin panel: http://localhost:4000/admin"
echo "👤 Default login: admin / admin"
echo ""
echo "Press Ctrl+C to stop the server"
echo "============================="

npm run dev