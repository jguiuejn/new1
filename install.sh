#!/bin/bash

# Khan Store - Ubuntu Installation Script
echo "🚀 Installing Khan Store on Ubuntu..."

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "📦 Installing Node.js..."
    curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
    sudo apt-get install -y nodejs
else
    echo "✅ Node.js is already installed"
fi

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo "📦 Installing npm..."
    sudo apt-get install -y npm
else
    echo "✅ npm is already installed"
fi

# Install dependencies
echo "📦 Installing project dependencies..."
npm install

# Create .env file if it doesn't exist
if [ ! -f .env ]; then
    echo "⚙️ Creating .env file..."
    cat > .env << EOF
# Server Configuration
PORT=5000
NODE_ENV=development

# MongoDB Configuration (Optional - Simple server works without this)
MONGODB_URI=mongodb://localhost:27017/khan-store

# JWT Configuration
JWT_SECRET=your-super-secret-jwt-key-change-in-production
JWT_EXPIRE=30d

# Payment Configuration (Demo keys)
STRIPE_SECRET_KEY=sk_test_your_stripe_secret_key
EASYPAISA_MERCHANT_ID=your_easypaisa_merchant_id
JAZZCASH_MERCHANT_ID=your_jazzcash_merchant_id

# Email Configuration (Optional)
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASS=your-app-password

# File Upload Configuration
MAX_FILE_SIZE=5000000
UPLOAD_PATH=./frontend/images/products
EOF
    echo "✅ .env file created"
else
    echo "✅ .env file already exists"
fi

# Make scripts executable
chmod +x run-ubuntu.sh
chmod +x install.sh

echo ""
echo "🎉 Installation completed successfully!"
echo ""
echo "📝 To run the Khan Store:"
echo "   ./run-ubuntu.sh"
echo ""
echo "🌐 Or manually:"
echo "   npm run dev          # For development with auto-reload"
echo "   npm start            # For production"
echo "   node backend/server-simple.js  # For demo mode (no database required)"
echo ""
echo "📱 Access your store at: http://localhost:5000"
echo ""
