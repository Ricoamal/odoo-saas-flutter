#!/bin/bash

# Odoo Community Edition Setup Script
# This script sets up Odoo Community Edition for SaaS deployment

set -e

echo "🚀 Setting up Odoo Community Edition for SaaS..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running as root
if [[ $EUID -eq 0 ]]; then
   print_error "This script should not be run as root"
   exit 1
fi

# Update system
print_status "Updating system packages..."
sudo apt update && sudo apt upgrade -y

# Install dependencies
print_status "Installing dependencies..."
sudo apt install -y python3 python3-pip python3-dev
sudo apt install -y postgresql postgresql-contrib
sudo apt install -y nginx
sudo apt install -y git
sudo apt install -y build-essential libxml2-dev libxslt1-dev libldap2-dev libsasl2-dev libtiff5-dev libjpeg8-dev libopenjp2-7-dev zlib1g-dev libfreetype6-dev liblcms2-dev libwebp-dev libharfbuzz-dev libfribidi-dev libxcb1-dev libpq-dev

# Create Odoo user
print_status "Creating Odoo user..."
sudo useradd -m -d /opt/odoo -U -r -s /bin/bash odoo

# Install Odoo
print_status "Installing Odoo Community Edition..."
sudo su - odoo -c "git clone https://github.com/odoo/odoo.git /opt/odoo/odoo"
cd /opt/odoo/odoo
sudo pip3 install -r requirements.txt

# Create custom addons directory
print_status "Creating custom addons directory..."
sudo mkdir -p /opt/odoo/custom_addons
sudo chown odoo:odoo /opt/odoo/custom_addons

# Create Odoo configuration
print_status "Creating Odoo configuration..."
sudo mkdir -p /etc/odoo
sudo tee /etc/odoo/odoo.conf > /dev/null <<EOF
[options]
admin_passwd = admin123
db_host = localhost
db_port = 5432
db_user = odoo
db_password = odoo_password
addons_path = /opt/odoo/odoo/addons,/opt/odoo/custom_addons
data_dir = /var/lib/odoo
logfile = /var/log/odoo/odoo.log
log_level = info
EOF

# Create log directory
sudo mkdir -p /var/log/odoo
sudo chown odoo:odoo /var/log/odoo

# Create data directory
sudo mkdir -p /var/lib/odoo
sudo chown odoo:odoo /var/lib/odoo

# Setup PostgreSQL
print_status "Setting up PostgreSQL..."
sudo -u postgres createuser --createdb --username postgres --no-createrole --no-superuser odoo
sudo -u postgres psql -c "ALTER USER odoo WITH PASSWORD 'odoo_password';"

# Create systemd service
print_status "Creating systemd service..."
sudo tee /etc/systemd/system/odoo.service > /dev/null <<EOF
[Unit]
Description=Odoo
After=network.target postgresql.service

[Service]
Type=simple
User=odoo
Group=odoo
ExecStart=/opt/odoo/odoo/odoo-bin -c /etc/odoo/odoo.conf
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF

# Enable and start Odoo service
print_status "Starting Odoo service..."
sudo systemctl daemon-reload
sudo systemctl enable odoo
sudo systemctl start odoo

# Setup Nginx
print_status "Setting up Nginx..."
sudo tee /etc/nginx/sites-available/odoo > /dev/null <<EOF
upstream odoo {
    server 127.0.0.1:8069;
}

server {
    listen 80;
    server_name _;
    
    # Proxy to Odoo
    location / {
        proxy_pass http://odoo;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
    }
    
    # WebSocket support
    location /websocket {
        proxy_pass http://odoo;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection "upgrade";
    }
}
EOF

# Enable Nginx site
sudo ln -sf /etc/nginx/sites-available/odoo /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default
sudo systemctl restart nginx

# Setup firewall
print_status "Setting up firewall..."
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw --force enable

# Create backup script
print_status "Creating backup script..."
sudo tee /opt/scripts/backup_odoo.sh > /dev/null <<'EOF'
#!/bin/bash
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="/opt/backups"

# Create backup directory
mkdir -p $BACKUP_DIR

# Database backup
sudo -u postgres pg_dump odoo > $BACKUP_DIR/odoo_db_$DATE.sql

# File storage backup
sudo tar -czf $BACKUP_DIR/odoo_files_$DATE.tar.gz /var/lib/odoo

# Clean old backups (keep 30 days)
find $BACKUP_DIR -name "*.sql" -mtime +30 -delete
find $BACKUP_DIR -name "*.tar.gz" -mtime +30 -delete

echo "Backup completed: $BACKUP_DIR/odoo_db_$DATE.sql"
echo "Backup completed: $BACKUP_DIR/odoo_files_$DATE.tar.gz"
EOF

sudo chmod +x /opt/scripts/backup_odoo.sh

# Setup log rotation
print_status "Setting up log rotation..."
sudo tee /etc/logrotate.d/odoo > /dev/null <<EOF
/var/log/odoo/*.log {
    daily
    missingok
    rotate 52
    compress
    delaycompress
    notifempty
    create 644 odoo odoo
    postrotate
        systemctl reload odoo
    endscript
}
EOF

print_status "Odoo setup completed!"
echo ""
echo "🎉 Odoo Community Edition is now installed and running!"
echo ""
echo "📋 Next steps:"
echo "1. Access Odoo at: http://$(hostname -I | awk '{print $1}'):8069"
echo "2. Create your first database"
echo "3. Install required modules (CRM, Sales, Accounting)"
echo "4. Configure your Flutter app to connect to Odoo"
echo "5. Set up SSL certificate with: sudo certbot --nginx -d your-domain.com"
echo ""
echo "🔧 Useful commands:"
echo "- Check Odoo status: sudo systemctl status odoo"
echo "- View Odoo logs: sudo journalctl -u odoo -f"
echo "- Restart Odoo: sudo systemctl restart odoo"
echo "- Backup: sudo /opt/scripts/backup_odoo.sh"
echo ""
echo "⚠️  Important:"
echo "- Change the admin password in /etc/odoo/odoo.conf"
echo "- Update the database password in PostgreSQL"
echo "- Configure your domain name in Nginx"
echo "- Set up SSL certificate for production use"
