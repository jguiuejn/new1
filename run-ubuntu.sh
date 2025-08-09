#!/bin/bash

# Khan Store - Ubuntu Run Script
echo "🚀 Starting Khan Store on Ubuntu..."

# Check if dependencies are installed
if [ ! -d "node_modules" ]; then
    echo "❌ Dependencies not found. Please run ./install.sh first"
    exit 1
fi

# Function to check if port is available
check_port() {
    if lsof -Pi :5000 -sTCP:LISTEN -t >/dev/null ; then
        echo "⚠️  Port 5000 is already in use"
        echo "🔄 Killing existing process..."
        sudo kill -9 $(lsof -t -i:5000) 2>/dev/null || true
        sleep 2
    fi
}

# Function to start simple server (recommended for Ubuntu)
start_simple_server() {
    echo "🎯 Starting Khan Store in demo mode (no database required)..."
    echo "📱 Server will be available at: http://localhost:5000"
    echo "🛑 Press Ctrl+C to stop the server"
    echo ""
    node backend/server-simple.js
}

# Function to start full server (requires MongoDB)
start_full_server() {
    echo "🎯 Starting Khan Store with full features..."
    
    # Check if MongoDB is running
    if ! pgrep -x "mongod" > /dev/null; then
        echo "⚠️  MongoDB is not running"
        echo "💡 Starting MongoDB..."
        sudo systemctl start mongod 2>/dev/null || {
            echo "❌ Could not start MongoDB"
            echo "💡 Install MongoDB with: sudo apt install -y mongodb"
            echo "🔄 Falling back to demo mode..."
            start_simple_server
            return
        }
    fi
    
    echo "📱 Server will be available at: http://localhost:5000"
    echo "🛑 Press Ctrl+C to stop the server"
    echo ""
    npm run dev
}

# Main menu
echo "Choose how to run Khan Store:"
echo "1) Demo Mode (No database required) - Recommended"
echo "2) Full Mode (Requires MongoDB)"
echo "3) Production Mode"
echo ""
read -p "Enter your choice (1-3): " choice

check_port

case $choice in
    1)
        start_simple_server
        ;;
    2)
        start_full_server
        ;;
    3)
        echo "🚀 Starting in production mode..."
        NODE_ENV=production npm start
        ;;
    *)
        echo "🎯 Starting in demo mode (default)..."
        start_simple_server
        ;;
esac
