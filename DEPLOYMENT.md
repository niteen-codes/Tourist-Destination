# 🌐 Tourist Destination - Production Deployment Guide

## 🚀 Quick Start for Going Live

This guide will help you deploy the Tourist Destination application to make it accessible to everyone on the internet.

## 🎯 Deployment Options

### Option 1: Cloud Platforms (Recommended for Beginners)

#### A. Heroku Deployment
```bash
# 1. Install Heroku CLI and login
heroku login

# 2. Create application
heroku create your-tourist-app-name

# 3. Add MySQL database
heroku addons:create cleardb:ignite

# 4. Set environment variables
heroku config:set DB_USERNAME=your_username
heroku config:set DB_PASSWORD=your_password

# 5. Deploy
git push heroku main
```

#### B. Railway Deployment
1. Visit https://railway.app
2. Connect your GitHub repository
3. Add MySQL database from marketplace
4. Deploy automatically

#### C. DigitalOcean App Platform
1. Visit https://cloud.digitalocean.com/apps
2. Create new app from GitHub
3. Configure environment variables
4. Deploy

### Option 2: VPS Deployment (More Control)

#### Popular VPS Providers:
- **DigitalOcean**: $5-10/month
- **Linode**: $5-10/month  
- **Vultr**: $3.50-10/month
- **AWS EC2**: Variable pricing

#### VPS Setup Steps:

1. **Create VPS Instance**
   - Choose Ubuntu 22.04 LTS
   - Minimum: 2GB RAM, 25GB SSD
   - Get your server IP address

2. **Initial Server Setup**
   ```bash
   # SSH into your server
   ssh root@your-server-ip
   
   # Update system
   apt update && apt upgrade -y
   
   # Install Docker
   curl -fsSL https://get.docker.com -o get-docker.sh
   sh get-docker.sh
   
   # Install Docker Compose
   curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
   chmod +x /usr/local/bin/docker-compose
   
   # Install Git
   apt install git -y
   ```

3. **Deploy Your Application**
   ```bash
   # Clone your repository
   git clone https://github.com/yourusername/TouristDestination.git
   cd TouristDestination
   
   # Copy environment template
   cp .env.example .env
   
   # Edit environment variables (use nano or vim)
   nano .env
   
   # Make deployment script executable
   chmod +x deploy-production.sh
   
   # Run deployment
   ./deploy-production.sh
   ```

## 🔧 Configuration Files

### Environment Variables (.env)
```bash
# Database Configuration
DB_NAME=tourist
DB_USERNAME=tourist_user
DB_PASSWORD=YourSecurePassword123!
MYSQL_ROOT_PASSWORD=YourSecureRootPassword123!

# Application Configuration  
APP_PORT=8080
DOMAIN_NAME=yourdomain.com

# Email Configuration (Optional)
SMTP_USERNAME=your-email@gmail.com
SMTP_PASSWORD=your-app-password
```

### DNS Configuration
After deploying to your VPS:
1. Point your domain's A record to your server IP
2. Wait for DNS propagation (up to 48 hours)
3. Configure SSL certificate using Let's Encrypt

## 🔒 SSL Certificate Setup (For Custom Domain)

```bash
# Install Certbot
apt install certbot python3-certbot-nginx -y

# Get SSL certificate
certbot --nginx -d yourdomain.com -d www.yourdomain.com

# Auto-renewal (add to crontab)
crontab -e
# Add: 0 12 * * * /usr/bin/certbot renew --quiet
```

## 🏗️ Production Commands

### Deploy/Update Application
```bash
./deploy-production.sh
```

### View Application Logs
```bash
docker-compose -f docker-compose.prod.yml logs -f
```

### Stop Application
```bash
docker-compose -f docker-compose.prod.yml down
```

### Backup Database
```bash
docker exec tourist_mysql_prod mysqldump -u root -p tourist > backup_$(date +%Y%m%d).sql
```

### Scale Application (Multiple Instances)
```bash
docker-compose -f docker-compose.prod.yml up -d --scale tourist-app=3
```

## 🌍 Making Your Site Accessible

### Option A: Free Domain
- Use services like Freenom, No-IP for free domains
- Point domain to your server IP

### Option B: Purchase Domain
- Buy from Namecheap, GoDaddy, etc.
- Configure DNS A record to your server IP

### Option C: Use Server IP Directly
- Access via: `http://your-server-ip:8080/tourist-destination/`

## 📊 Monitoring & Maintenance

### Health Checks
```bash
# Check application status
curl http://yourdomain.com/health

# Check database connection
docker exec tourist_mysql_prod mysql -u root -p -e "SELECT 1"
```

### Log Monitoring
```bash
# Application logs
docker-compose -f docker-compose.prod.yml logs tourist-app

# Database logs  
docker-compose -f docker-compose.prod.yml logs mysql

# Nginx logs
docker-compose -f docker-compose.prod.yml logs nginx
```

### Performance Monitoring
- Set up monitoring with tools like:
  - **Uptime Robot** (free uptime monitoring)
  - **New Relic** (application performance)
  - **Grafana + Prometheus** (advanced monitoring)

## 🔥 Troubleshooting

### Common Issues:

1. **Application won't start**
   ```bash
   # Check logs
   docker-compose -f docker-compose.prod.yml logs
   
   # Check database connection
   docker-compose -f docker-compose.prod.yml exec tourist-app ping mysql
   ```

2. **Database connection failed**
   - Verify environment variables in `.env`
   - Check database container status
   - Verify credentials

3. **SSL Certificate issues**
   ```bash
   # Renew certificate
   certbot renew
   
   # Check certificate status
   certbot certificates
   ```

4. **High memory usage**
   ```bash
   # Monitor resource usage
   docker stats
   
   # Adjust Java memory settings in docker-compose.prod.yml
   ```

## 🎯 Success Checklist

- [ ] Application accessible via domain/IP
- [ ] Database connections working
- [ ] Booking functionality tested
- [ ] Email notifications working (if configured)
- [ ] SSL certificate installed (for custom domain)
- [ ] Monitoring set up
- [ ] Backup strategy implemented
- [ ] Firewall configured
- [ ] DNS records propagated

## 📞 Support

For deployment issues:
1. Check application logs
2. Verify environment configuration
3. Test database connectivity
4. Check firewall settings

---

## 💡 Cost Estimates

### Free Options:
- **Railway**: $5 free credit/month
- **Render**: Free tier available
- **Heroku**: Limited free tier

### Paid Options:
- **VPS**: $5-10/month
- **Domain**: $10-15/year
- **SSL**: Free with Let's Encrypt

**Total Monthly Cost: $5-15 for full production setup**

---

🎉 **Your Tourist Destination website will be live and accessible to everyone worldwide!**