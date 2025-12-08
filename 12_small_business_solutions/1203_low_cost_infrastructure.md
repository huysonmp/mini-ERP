# Hạ Tầng Chi Phí Thấp Cho Doanh Nghiệp Nhỏ

## Tổng Quan

```
┌─────────────────────────────────────────────────────────────────────┐
│                    MỤC TIÊU HẠ TẦNG SME                             │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   💰 Chi phí: < 1 triệu VNĐ/tháng                                  │
│   ⚡ Hiệu năng: Đủ cho 1-5 users đồng thời                         │
│   🔒 Bảo mật: Cơ bản nhưng đầy đủ                                  │
│   🔧 Quản lý: Dễ dàng, ít kỹ thuật                                 │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

## 1. Các Phương Án Hosting

### So sánh tổng quan

| Phương án | Chi phí/tháng | Phù hợp | Kỹ thuật cần |
|-----------|---------------|---------|--------------|
| **Shared Hosting** | 50-150K | 1 store, < 1000 SP | Thấp |
| **VPS cơ bản** | 150-400K | 1-3 stores | Trung bình |
| **Cloud (DigitalOcean/Vultr)** | 150-300K | 1-5 stores | Trung bình |
| **PaaS (Railway/Render)** | 0-200K | 1 store, test | Thấp |

---

### Phương án 1: Shared Hosting (Đơn giản nhất)

**Phù hợp:** Cửa hàng nhỏ, < 500 sản phẩm, 1-2 users

#### Nhà cung cấp đề xuất (Việt Nam)

| Nhà cung cấp | Gói | Giá/tháng | Specs |
|--------------|-----|-----------|-------|
| **AZDIGI** | Business | 99K | 10GB SSD, SSL free |
| **Hostinger VN** | Premium | 79K | 100GB, SSL free |
| **MatBao** | Pro | 150K | 5GB SSD, SSL free |
| **Inet** | Startup | 89K | 5GB SSD |

#### Ưu điểm
- ✅ Rẻ nhất
- ✅ Không cần quản lý server
- ✅ Có cPanel dễ dùng
- ✅ Support tiếng Việt

#### Nhược điểm
- ❌ Hiệu năng giới hạn
- ❌ Chia sẻ tài nguyên
- ❌ Khó scale

#### Cách setup

```
1. Đăng ký hosting + domain
2. Truy cập cPanel
3. Tạo database MySQL
4. Upload source code qua File Manager
5. Chạy installer
6. Done!
```

---

### Phương án 2: VPS Cơ Bản (Khuyến nghị)

**Phù hợp:** 1-3 cửa hàng, 1000-5000 sản phẩm, 3-5 users

#### Nhà cung cấp đề xuất

| Nhà cung cấp | Gói | Giá/tháng | Specs |
|--------------|-----|-----------|-------|
| **Vultr** | Cloud Compute | $6 (~150K) | 1 vCPU, 1GB RAM, 25GB SSD |
| **DigitalOcean** | Basic Droplet | $6 (~150K) | 1 vCPU, 1GB RAM, 25GB SSD |
| **Linode** | Nanode | $5 (~125K) | 1 vCPU, 1GB RAM, 25GB SSD |
| **AZDIGI VPS** | VPS 1 | 199K | 1 vCPU, 1GB RAM, 20GB SSD |
| **123Host** | VPS Basic | 150K | 1 vCPU, 1GB RAM, 20GB SSD |

#### Cấu hình đề xuất cho SME

```
┌─────────────────────────────────────────────────────────────────────┐
│                    CẤU HÌNH VPS ĐỀ XUẤT                             │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   CPU:     1-2 vCPU                                                │
│   RAM:     1-2 GB                                                  │
│   Storage: 25-50 GB SSD                                            │
│   OS:      Ubuntu 22.04 LTS                                        │
│   Backup:  Weekly (included hoặc +50K)                             │
│                                                                     │
│   Chi phí ước tính: 150-300K/tháng                                 │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

#### Script cài đặt tự động

```bash
#!/bin/bash
# Mini ERP SME - Auto Install Script
# Chạy trên Ubuntu 22.04

# Update system
sudo apt update && sudo apt upgrade -y

# Install Node.js 18
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs

# Install PM2
sudo npm install -g pm2

# Install Nginx
sudo apt install -y nginx

# Install Certbot (SSL)
sudo apt install -y certbot python3-certbot-nginx

# Clone và setup ứng dụng
cd /var/www
git clone https://github.com/mini-erp/sme-edition.git mini-erp
cd mini-erp
npm install
cp .env.example .env

# Setup database (SQLite cho SME)
npm run db:setup

# Start với PM2
pm2 start npm --name "mini-erp" -- start
pm2 save
pm2 startup

# Cấu hình Nginx
sudo cat > /etc/nginx/sites-available/mini-erp << 'EOF'
server {
    listen 80;
    server_name your-domain.com;
    
    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
EOF

sudo ln -s /etc/nginx/sites-available/mini-erp /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx

# Cài SSL
sudo certbot --nginx -d your-domain.com

echo "Installation completed!"
echo "Access: https://your-domain.com"
```

---

### Phương án 3: PaaS (Không cần quản lý server)

**Phù hợp:** Test, demo, cửa hàng rất nhỏ

#### Nhà cung cấp

| Nhà cung cấp | Free tier | Paid | Đặc điểm |
|--------------|-----------|------|----------|
| **Railway** | $5/tháng free | $5+ | Dễ deploy |
| **Render** | 750h free | $7+ | Auto-deploy |
| **Vercel** | Generous free | $20+ | Tốt cho Next.js |
| **Fly.io** | 3 VMs free | $5+ | Edge computing |

#### Deploy lên Railway (ví dụ)

```bash
# 1. Cài Railway CLI
npm install -g @railway/cli

# 2. Login
railway login

# 3. Init project
railway init

# 4. Deploy
railway up

# Done! Railway tự động cấp domain
```

---

## 2. Database Options

### So sánh

| Database | Chi phí | Phù hợp | Quản lý |
|----------|---------|---------|---------|
| **SQLite** | Free | < 3000 SP, 1 store | Không cần |
| **MySQL (self-hosted)** | Free | Đa store | Cần backup |
| **PostgreSQL (cloud)** | Free-$15 | Scale lớn | Tự động |

### SQLite (Khuyến nghị cho SME)

```
Ưu điểm:
✅ Không cần cài đặt
✅ Backup = copy 1 file
✅ Đủ cho 99% SME
✅ Không có chi phí

Nhược điểm:
❌ Không phù hợp nhiều user đồng thời (> 10)
❌ Khó scale

File location: /data/mini-erp.db
Backup: cp mini-erp.db mini-erp-backup-$(date +%Y%m%d).db
```

---

## 3. Backup Strategy

### Tự động backup hàng ngày

```bash
#!/bin/bash
# /scripts/backup.sh

# Cấu hình
BACKUP_DIR="/backups"
APP_DIR="/var/www/mini-erp"
DATE=$(date +%Y%m%d_%H%M%S)

# Tạo thư mục backup
mkdir -p $BACKUP_DIR

# Backup database
cp $APP_DIR/data/mini-erp.db $BACKUP_DIR/db_$DATE.db

# Backup uploads (nếu có)
tar -czf $BACKUP_DIR/uploads_$DATE.tar.gz $APP_DIR/uploads/

# Xóa backup cũ hơn 7 ngày
find $BACKUP_DIR -type f -mtime +7 -delete

# Upload lên Google Drive (optional)
# rclone copy $BACKUP_DIR gdrive:mini-erp-backups/
```

### Cron job

```bash
# Backup mỗi ngày lúc 2:00 AM
0 2 * * * /scripts/backup.sh >> /var/log/backup.log 2>&1
```

### Backup lên cloud (chi phí thấp)

| Dịch vụ | Free tier | Giá | Ghi chú |
|---------|-----------|-----|---------|
| Google Drive | 15GB | Free | Dùng rclone |
| Backblaze B2 | 10GB | $0.005/GB | Rẻ nhất |
| Cloudflare R2 | 10GB | Free egress | Không tính phí download |

---

## 4. Domain & SSL

### Domain

| Nhà cung cấp | Giá .vn/năm | Giá .com/năm |
|--------------|-------------|--------------|
| **Tenten** | 450K | 250K |
| **MatBao** | 500K | 280K |
| **Inet** | 480K | 260K |
| **Namecheap** | - | $9 (~220K) |

### SSL Certificate (Miễn phí)

```bash
# Let's Encrypt (miễn phí, tự động renew)
sudo certbot --nginx -d your-domain.com

# Auto-renew
sudo certbot renew --dry-run
```

---

## 5. Tổng Chi Phí Ước Tính

### Option A: Tiết kiệm tối đa

| Hạng mục | Chi phí/tháng | Chi phí/năm |
|----------|---------------|-------------|
| Shared Hosting | 100K | 1.2 triệu |
| Domain .com | 20K | 250K |
| SSL | 0 | 0 |
| Backup (Google Drive) | 0 | 0 |
| **Tổng** | **120K** | **1.45 triệu** |

### Option B: Cân bằng (Khuyến nghị)

| Hạng mục | Chi phí/tháng | Chi phí/năm |
|----------|---------------|-------------|
| VPS (Vultr/DO) | 150K | 1.8 triệu |
| Domain .vn | 40K | 480K |
| SSL | 0 | 0 |
| Backup (Backblaze) | 20K | 240K |
| **Tổng** | **210K** | **2.52 triệu** |

### Option C: Thoải mái hơn

| Hạng mục | Chi phí/tháng | Chi phí/năm |
|----------|---------------|-------------|
| VPS 2GB RAM | 300K | 3.6 triệu |
| Domain .vn | 40K | 480K |
| SSL | 0 | 0 |
| Managed backup | 100K | 1.2 triệu |
| **Tổng** | **440K** | **5.28 triệu** |

---

## 6. Monitoring (Miễn phí)

### Uptime monitoring

| Dịch vụ | Free tier | Tính năng |
|---------|-----------|-----------|
| **UptimeRobot** | 50 monitors | Check mỗi 5 phút |
| **Better Uptime** | Unlimited | SMS alert |
| **Freshping** | 50 monitors | Multi-location |

### Setup UptimeRobot

```
1. Đăng ký: https://uptimerobot.com
2. Add Monitor → HTTP(s)
3. URL: https://your-domain.com
4. Interval: 5 minutes
5. Alert contacts: Email, Telegram
```

---

## 7. Checklist Hạ Tầng

### Bắt buộc

- [ ] Server/Hosting hoạt động
- [ ] Domain đã trỏ về server
- [ ] SSL certificate active
- [ ] Ứng dụng chạy OK
- [ ] Backup tự động hàng ngày

### Khuyến nghị

- [ ] Uptime monitoring
- [ ] Firewall cấu hình
- [ ] Fail2ban (chống brute-force)
- [ ] Log rotation

### Optional

- [ ] CDN (Cloudflare free)
- [ ] Error tracking (Sentry free)
- [ ] Analytics (Plausible/Umami)

---

## Tổng Kết

```
┌─────────────────────────────────────────────────────────────────────┐
│                    KHUYẾN NGHỊ CHO SME                              │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   🥇 VPS $6/tháng (Vultr/DigitalOcean)                             │
│      + SQLite database                                              │
│      + Let's Encrypt SSL                                            │
│      + Google Drive backup                                          │
│                                                                     │
│   💰 Tổng: ~200K/tháng = 2.4 triệu/năm                             │
│                                                                     │
│   ⚡ Đủ cho: 1-3 stores, 5000 SP, 5 users đồng thời                │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```
