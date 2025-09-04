# 🚀 Odoo Community SaaS Setup Guide

## Overview
This guide will help you set up Odoo Community Edition as a self-hosted SaaS platform that your Flutter app will connect to.

## 🏗️ Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Flutter App   │────│   Odoo Server   │────│   PostgreSQL    │
│   (Frontend)    │    │   (Backend)     │    │   (Database)    │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

## 📋 Prerequisites

### Server Requirements
- **OS**: Ubuntu 20.04+ / CentOS 8+ / Debian 11+
- **RAM**: Minimum 4GB, Recommended 8GB+
- **Storage**: Minimum 50GB SSD
- **CPU**: 2+ cores
- **Network**: Stable internet connection

### Software Requirements
- Python 3.8+
- PostgreSQL 12+
- Nginx
- Redis (optional, for performance)
- Docker (optional, for containerized deployment)

## 🚀 Installation Options

### Option 1: Docker Installation (Recommended)
```bash
# Create docker-compose.yml
version: '3.8'
services:
  db:
    image: postgres:13
    environment:
      POSTGRES_DB: odoo
      POSTGRES_USER: odoo
      POSTGRES_PASSWORD: odoo_password
    volumes:
      - odoo-db-data:/var/lib/postgresql/data
    restart: always

  odoo:
    image: odoo:16.0
    depends_on:
      - db
    ports:
      - "8069:8069"
    volumes:
      - odoo-web-data:/var/lib/odoo
      - ./addons:/mnt/extra-addons
    environment:
      HOST: db
      USER: odoo
      PASSWORD: odoo_password
    restart: always

  nginx:
    image: nginx:alpine
    ports:
      - "80:80"
      - "443:443"
    volumes:
      - ./nginx.conf:/etc/nginx/nginx.conf
      - ./ssl:/etc/nginx/ssl
    depends_on:
      - odoo
    restart: always

volumes:
  odoo-db-data:
  odoo-web-data:
```

### Option 2: Manual Installation
```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install dependencies
sudo apt install -y python3 python3-pip python3-dev
sudo apt install -y postgresql postgresql-contrib
sudo apt install -y nginx
sudo apt install -y git

# Install Odoo
sudo useradd -m -d /opt/odoo -U -r -s /bin/bash odoo
sudo su - odoo -c "git clone https://github.com/odoo/odoo.git /opt/odoo/odoo"
cd /opt/odoo/odoo
sudo pip3 install -r requirements.txt
```

## 🔧 Configuration

### 1. Odoo Configuration File
Create `/etc/odoo/odoo.conf`:
```ini
[options]
admin_passwd = your_admin_password
db_host = localhost
db_port = 5432
db_user = odoo
db_password = odoo_password
addons_path = /opt/odoo/odoo/addons,/opt/odoo/custom_addons
data_dir = /var/lib/odoo
logfile = /var/log/odoo/odoo.log
log_level = info
```

### 2. Multi-Tenancy Setup
```python
# Create custom module for multi-tenancy
# /opt/odoo/custom_addons/saas_management/__manifest__.py
{
    'name': 'SaaS Management',
    'version': '16.0.1.0.0',
    'category': 'Sales',
    'summary': 'Multi-tenant SaaS management',
    'description': """
        Multi-tenant management for Odoo SaaS platform
    """,
    'depends': ['base', 'sale', 'crm', 'account'],
    'data': [
        'security/ir.model.access.csv',
        'views/saas_tenant_views.xml',
        'views/saas_subscription_views.xml',
    ],
    'installable': True,
    'application': True,
}
```

### 3. Nginx Configuration
Create `/etc/nginx/sites-available/odoo`:
```nginx
upstream odoo {
    server 127.0.0.1:8069;
}

server {
    listen 80;
    server_name your-domain.com;
    
    # Redirect to HTTPS
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    server_name your-domain.com;
    
    ssl_certificate /etc/nginx/ssl/cert.pem;
    ssl_certificate_key /etc/nginx/ssl/key.pem;
    
    # Proxy to Odoo
    location / {
        proxy_pass http://odoo;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
    
    # WebSocket support
    location /websocket {
        proxy_pass http://odoo;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
    }
}
```

## 🔐 Security Setup

### 1. SSL Certificate
```bash
# Install Certbot
sudo apt install certbot python3-certbot-nginx

# Get SSL certificate
sudo certbot --nginx -d your-domain.com
```

### 2. Firewall Configuration
```bash
# Configure UFW
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw enable
```

### 3. Database Security
```sql
-- Create dedicated database user
CREATE USER odoo_user WITH PASSWORD 'strong_password';
GRANT CONNECT ON DATABASE odoo TO odoo_user;
GRANT USAGE ON SCHEMA public TO odoo_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO odoo_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO odoo_user;
```

## 📊 Multi-Tenancy Configuration

### 1. Database Per Tenant
```python
# /opt/odoo/custom_addons/saas_management/models/saas_tenant.py
from odoo import models, fields, api

class SaasTenant(models.Model):
    _name = 'saas.tenant'
    _description = 'SaaS Tenant'

    name = fields.Char('Tenant Name', required=True)
    database_name = fields.Char('Database Name', required=True)
    domain = fields.Char('Domain')
    subscription_plan = fields.Selection([
        ('basic', 'Basic'),
        ('professional', 'Professional'),
        ('enterprise', 'Enterprise')
    ], default='basic')
    status = fields.Selection([
        ('active', 'Active'),
        ('suspended', 'Suspended'),
        ('cancelled', 'Cancelled')
    ], default='active')
    user_limit = fields.Integer('User Limit', default=5)
    storage_limit = fields.Integer('Storage Limit (GB)', default=10)
```

### 2. API Endpoints for Flutter
```python
# /opt/odoo/custom_addons/saas_management/controllers/main.py
from odoo import http
from odoo.http import request
import json

class SaasApiController(http.Controller):
    
    @http.route('/api/v1/auth/login', type='json', auth='public')
    def login(self, email, password, database=None):
        try:
            # Authenticate user
            uid = request.env['res.users'].authenticate(
                database or 'odoo_main',
                email,
                password,
                {}
            )
            
            if uid:
                user = request.env['res.users'].browse(uid)
                return {
                    'success': True,
                    'user_id': uid,
                    'name': user.name,
                    'email': user.email,
                    'role': self._get_user_role(user)
                }
            else:
                return {'success': False, 'error': 'Invalid credentials'}
                
        except Exception as e:
            return {'success': False, 'error': str(e)}
    
    @http.route('/api/v1/dashboard', type='json', auth='user')
    def get_dashboard(self):
        try:
            # Get dashboard data
            leads_count = request.env['crm.lead'].search_count([])
            orders_count = request.env['sale.order'].search_count([])
            invoices_count = request.env['account.move'].search_count([
                ('move_type', '=', 'out_invoice')
            ])
            
            return {
                'success': True,
                'data': {
                    'leads_count': leads_count,
                    'orders_count': orders_count,
                    'invoices_count': invoices_count,
                }
            }
        except Exception as e:
            return {'success': False, 'error': str(e)}
    
    def _get_user_role(self, user):
        if user.has_group('base.group_system'):
            return 'owner'
        elif user.has_group('base.group_user'):
            return 'tenant'
        else:
            return 'tenant'
```

## 🔄 Flutter App Configuration

### 1. Update API Service
```dart
// lib/core/config/app_config.dart
class AppConfig {
  // Odoo Configuration
  static const String odooBaseUrl = 'https://your-odoo-domain.com';
  static const String odooApiVersion = '/api/v1';
  
  // Database Configuration
  static const String defaultDatabase = 'odoo_main';
  
  // Feature Flags
  static const bool enableMultiTenancy = true;
  static const bool enableRealTimeUpdates = true;
}
```

### 2. Odoo-Specific API Service
```dart
// lib/core/services/odoo_api_service.dart
class OdooApiService {
  static const String _baseUrl = AppConfig.odooBaseUrl;
  
  // Odoo uses JSON-RPC for API calls
  Future<AuthResponse> login(LoginRequest request) async {
    try {
      final response = await _dio.post('/web/session/authenticate', data: {
        'jsonrpc': '2.0',
        'method': 'call',
        'params': {
          'db': request.database ?? AppConfig.defaultDatabase,
          'login': request.email,
          'password': request.password,
        }
      });
      
      // Handle Odoo response format
      if (response.data['result'] != null) {
        // Store session and return user data
        return AuthResponse(/* ... */);
      }
    } catch (e) {
      throw Exception('Authentication failed');
    }
  }
}
```

## 📈 Monitoring & Maintenance

### 1. Backup Strategy
```bash
#!/bin/bash
# /opt/scripts/backup_odoo.sh

DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="/opt/backups"

# Database backup
pg_dump odoo > $BACKUP_DIR/odoo_db_$DATE.sql

# File storage backup
tar -czf $BACKUP_DIR/odoo_files_$DATE.tar.gz /var/lib/odoo

# Clean old backups (keep 30 days)
find $BACKUP_DIR -name "*.sql" -mtime +30 -delete
find $BACKUP_DIR -name "*.tar.gz" -mtime +30 -delete
```

### 2. Performance Monitoring
```bash
# Install monitoring tools
sudo apt install htop iotop nethogs

# Monitor Odoo processes
sudo systemctl status odoo
sudo journalctl -u odoo -f

# Monitor database
sudo -u postgres psql -c "SELECT * FROM pg_stat_activity;"
```

### 3. Log Rotation
```bash
# /etc/logrotate.d/odoo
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
```

## 🚀 Deployment Checklist

### Pre-Deployment
- [ ] Server provisioned and configured
- [ ] Domain name registered and DNS configured
- [ ] SSL certificate obtained
- [ ] Firewall configured
- [ ] Database created and secured

### Odoo Installation
- [ ] Odoo installed and configured
- [ ] Custom modules installed
- [ ] Multi-tenancy configured
- [ ] API endpoints tested
- [ ] Backup system configured

### Flutter App Integration
- [ ] API service updated for Odoo
- [ ] Authentication flow tested
- [ ] Multi-tenant support implemented
- [ ] Real-time updates configured
- [ ] Error handling implemented

### Post-Deployment
- [ ] Performance monitoring active
- [ ] Backup system tested
- [ ] Security audit completed
- [ ] User documentation created
- [ ] Support system in place

## 💡 Best Practices

1. **Database Management**
   - Use separate databases for each tenant
   - Regular backups and maintenance
   - Monitor database performance

2. **Security**
   - Regular security updates
   - Strong password policies
   - SSL/TLS encryption
   - Access logging

3. **Performance**
   - Use Redis for caching
   - Optimize database queries
   - CDN for static assets
   - Load balancing for scale

4. **Monitoring**
   - Application performance monitoring
   - Error tracking and alerting
   - User activity monitoring
   - Resource usage tracking

This setup gives you a robust, scalable SaaS platform using Odoo Community Edition with your Flutter app as the frontend!
