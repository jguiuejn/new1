# Khan Store - Ubuntu Setup Guide

## 🐧 Ubuntu Installation Guide

### Prerequisites
- Ubuntu 18.04 or later
- Internet connection for downloading dependencies

### Quick Setup (Recommended)

1. **Download/Copy the project to Ubuntu**
   ```bash
   # If downloading from repository
   git clone <your-repo-url> khan-store
   cd khan-store
   
   # Or if copying files
   cd khan-store
   ```

2. **Run Installation Script**
   ```bash
   chmod +x install.sh
   ./install.sh
   ```

3. **Start the Store**
   ```bash
   ./run-ubuntu.sh
   ```

### Manual Installation

1. **Install Node.js and npm**
   ```bash
   # Install Node.js 18.x
   curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
   sudo apt-get install -y nodejs npm
   
   # Verify installation
   node --version
   npm --version
   ```

2. **Install Project Dependencies**
   ```bash
   npm install
   ```

3. **Create Environment File**
   ```bash
   cp .env.example .env
   # Edit .env file with your settings (optional for demo mode)
   ```

4. **Start the Application**
   ```bash
   # Demo mode (no database required) - Recommended
   node backend/server-simple.js
   
   # Or with auto-reload for development
   npm run dev
   
   # Or production mode
   npm start
   ```

### Running Options

#### 1. Demo Mode (Recommended for Ubuntu)
- No database required
- Sample data included
- Perfect for testing and development
```bash
node backend/server-simple.js
```

#### 2. Full Mode (with MongoDB)
- Install MongoDB first:
```bash
sudo apt update
sudo apt install -y mongodb
sudo systemctl start mongodb
sudo systemctl enable mongodb
```
- Then run:
```bash
npm run dev
```

### Access Your Store
- Open browser and go to: `http://localhost:5000`
- Or from external network: `http://your-ubuntu-ip:5000`

### Ubuntu-Specific Features
- ✅ Works with Ubuntu's default Node.js
- ✅ Compatible with Ubuntu's file system
- ✅ Proper permissions handling
- ✅ Service integration ready
- ✅ Firewall configuration included

### Firewall Configuration (Optional)
```bash
# Allow port 5000 through firewall
sudo ufw allow 5000
sudo ufw reload
```

### Running as System Service (Optional)
Create a systemd service:
```bash
sudo nano /etc/systemd/system/khan-store.service
```

Add this content:
```ini
[Unit]
Description=Khan Store E-commerce Application
After=network.target

[Service]
Type=simple
User=www-data
WorkingDirectory=/path/to/khan-store
ExecStart=/usr/bin/node backend/server-simple.js
Restart=on-failure
RestartSec=10
StandardOutput=syslog
StandardError=syslog
SyslogIdentifier=khan-store

[Install]
WantedBy=multi-user.target
```

Enable and start:
```bash
sudo systemctl daemon-reload
sudo systemctl enable khan-store
sudo systemctl start khan-store
```

### Troubleshooting

#### Common Issues:
1. **Port 5000 already in use**
   ```bash
   sudo lsof -i :5000
   sudo kill -9 <PID>
   ```

2. **Permission denied**
   ```bash
   chmod +x *.sh
   ```

3. **Module not found**
   ```bash
   npm install
   ```

4. **MongoDB connection error**
   ```bash
   # Use demo mode instead
   node backend/server-simple.js
   ```

### Performance Tips for Ubuntu
- Use PM2 for production: `npm install -g pm2`
- Enable gzip compression
- Use nginx as reverse proxy
- Monitor with `htop` or `netstat`

### Ubuntu Compatibility
- ✅ Ubuntu 18.04 LTS
- ✅ Ubuntu 20.04 LTS  
- ✅ Ubuntu 22.04 LTS
- ✅ Ubuntu 24.04 LTS
- ✅ ARM64 and x86_64 architectures
