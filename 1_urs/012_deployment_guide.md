# 012 - Deployment Guide: Setup Instructions

## 1. Prerequisites

### System Requirements
- **OS:** Windows 11
- **RAM:** 8GB minimum (16GB recommended)
- **Storage:** 20GB free space
- **Internet:** For initial setup only

---

## 2. Installation Steps

### Step 1: Install PostgreSQL

```bash
# Download PostgreSQL 15+
# URL: https://www.postgresql.org/download/windows/

# During installation:
# - Port: 5432 (default)
# - Password: Choose a strong password
# - Locale: Vietnamese_Vietnam.1258

# After installation, verify:
psql --version
# Should show: psql (PostgreSQL) 15.x
```

### Step 2: Install Python

```bash
# Download Python 3.11+
# URL: https://www.python.org/downloads/

# ✅ IMPORTANT: Check "Add Python to PATH"

# Verify installation:
python --version
# Should show: Python 3.11.x

pip --version
# Should show: pip 23.x
```

### Step 3: Install Flutter

```bash
# Download Flutter SDK
# URL: https://docs.flutter.dev/get-started/install/windows

# Extract to: C:\flutter

# Add to PATH:
# System Properties → Environment Variables → Path
# Add: C:\flutter\bin

# Verify installation:
flutter doctor

# Expected output:
# [✓] Flutter (Channel stable, 3.16.x)
# [✓] Windows Version (Installed version of Windows is version 10 or higher)
# [✓] Chrome - develop for the web
```

### Step 4: Install Git

```bash
# Download Git for Windows
# URL: https://git-scm.com/download/win

# Verify:
git --version
```

---

## 3. Project Setup

### Backend Setup

```bash
# 1. Navigate to project folder
cd "d:\ok\total\cutebaby\Mini ERP"

# 2. Create dev folder (once)
mkdir 3_dev
cd 3_dev

# 3. Create backend folder
mkdir backend
cd backend

# 3. Create virtual environment
python -m venv venv

# 4. Activate virtual environment
venv\Scripts\activate

# 5. Create requirements.txt
# (Copy content from section 4 below)

# 6. Install dependencies
pip install -r requirements.txt

# 7. Create .env file
copy .env.example .env
# Edit .env with your settings

# 8. Initialize database
python scripts/init_db.py

# 9. Run migrations (if using Alembic)
alembic upgrade head

# 10. Start server
uvicorn app.main:app --reload --port 8000
```

### Frontend Setup

```bash
# 1. Navigate to dev folder
cd "d:\ok\total\cutebaby\Mini ERP\3_dev"

# 2. Create Flutter project
mkdir frontend
cd frontend
flutter create oidd_rec1_flutter
cd oidd_rec1_flutter

# 3. Update pubspec.yaml
# (Copy dependencies from section 5 below)

# 4. Install dependencies
flutter pub get

# 5. Run web app
flutter run -d chrome --web-port 3000
```

---

## 4. Backend Requirements.txt

```txt
# Core Framework
fastapi==0.109.0
uvicorn[standard]==0.27.0
python-multipart==0.0.6

# Database
sqlalchemy==2.0.25
psycopg2-binary==2.9.9
alembic==1.13.1

# Data Validation
pydantic==2.5.3
pydantic-settings==2.1.0

# Data Processing
pandas==2.1.4
numpy==1.26.3
openpyxl==3.1.2

# Analytics
scikit-learn==1.4.0
scipy==1.11.4

# Utilities
python-dotenv==1.0.0
python-jose[cryptography]==3.3.0
passlib[bcrypt]==1.7.4

# Scheduling
apscheduler==3.10.4

# Export
reportlab==4.0.8
xlsxwriter==3.1.9

# HTTP Client
requests==2.31.0
httpx==0.26.0

# Testing
pytest==7.4.4
pytest-asyncio==0.23.3
```

---

## 5. Frontend pubspec.yaml

```yaml
name: oidd_rec1_flutter
description: Mini ERP for Retail Baby Products
version: 1.0.0

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  
  # State Management
  provider: ^6.1.1
  
  # HTTP & API
  dio: ^5.4.0
  
  # Data Visualization
  fl_chart: ^0.66.0
  
  # File Handling
  file_picker: ^6.1.1
  excel: ^4.0.2
  pdf: ^3.10.7
  
  # UI
  flutter_screenutil: ^5.9.0
  google_fonts: ^6.1.0
  
  # Utilities
  intl: ^0.18.1
  logger: ^2.0.2

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
```

---

## 6. Database Setup

### Create Database

```sql
-- Open pgAdmin or psql

-- Create database
CREATE DATABASE oidd_rec1;

-- Connect to database
\c oidd_rec1

-- Create extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm";

-- Verify
SELECT version();
```

### Environment Variables (.env)

```bash
# Database
DATABASE_URL=postgresql://postgres:YOUR_PASSWORD@localhost:5432/oidd_rec1

# API
API_V1_PREFIX=/api/v1
DEBUG=True

# CORS
BACKEND_CORS_ORIGINS=["http://localhost:3000"]

# Zalo (Phase 2)
ZALO_ACCESS_TOKEN=
ZALO_GROUP_ID=

# KiotViet (Phase 2)
KIOTVIET_CLIENT_ID=
KIOTVIET_CLIENT_SECRET=
KIOTVIET_RETAILER=
```

---

## 7. Running the Application

### Start Backend

```bash
# Terminal 1
cd "d:\ok\total\cutebaby\Mini ERP\3_dev\backend"
venv\Scripts\activate
uvicorn app.main:app --reload --port 8000

# Should see:
# INFO:     Uvicorn running on http://127.0.0.1:8000
# INFO:     Application startup complete.
```

### Start Frontend

```bash
# Terminal 2
cd "d:\ok\total\cutebaby\Mini ERP\3_dev\frontend\oidd_rec1_flutter"
flutter run -d chrome --web-port 3000

# Should see:
# Flutter run key commands.
# r Hot reload.
# R Hot restart.
# h List all available interactive commands.
# d Detach (terminate "flutter run" but leave application running).
# c Clear the screen
# q Quit (terminate the application on the device).
```

### Access Application

- **Frontend:** http://localhost:3000
- **Backend API:** http://localhost:8000
- **API Docs:** http://localhost:8000/docs

---

## 8. Verification Checklist

After setup, verify:

- [ ] PostgreSQL running (check pgAdmin)
- [ ] Backend server running (visit http://localhost:8000/docs)
- [ ] Frontend app running (visit http://localhost:3000)
- [ ] Can upload Excel file
- [ ] Dashboard displays data
- [ ] No console errors

---

## 9. Troubleshooting

### Issue: PostgreSQL not starting

```bash
# Check if service is running
services.msc
# Find "postgresql-x64-15"
# Right-click → Start

# Or via command line:
net start postgresql-x64-15
```

### Issue: Python packages fail to install

```bash
# Upgrade pip
python -m pip install --upgrade pip

# Install Visual C++ Build Tools if needed
# URL: https://visualstudio.microsoft.com/downloads/
```

### Issue: Flutter doctor shows errors

```bash
# Accept Android licenses (if needed)
flutter doctor --android-licenses

# Install Chrome (if not installed)
# URL: https://www.google.com/chrome/
```

### Issue: Port already in use

```bash
# Find process using port 8000
netstat -ano | findstr :8000

# Kill process
taskkill /PID <PID> /F

# Or use different port
uvicorn app.main:app --reload --port 8001
```

---

## 10. Backup & Restore

### Backup Database

```bash
# Manual backup
pg_dump -U postgres -d oidd_rec1 -F c -f backup_20241124.dump

# Restore
pg_restore -U postgres -d oidd_rec1 backup_20241124.dump
```

### Backup Application Files

```bash
# Copy entire project folder
xcopy "d:\ok\total\cutebaby\Mini ERP" "d:\backups\Mini ERP_20241124" /E /I
```

---

## 11. Next Steps

After successful setup:

1. ✅ Read `013_development_roadmap.md`
2. ✅ Start Week 1 development
3. ✅ Upload sample Excel files
4. ✅ Test basic dashboard

---

**Document Owner:** COO  
**Created by:** Cascade AI  
**Date:** 24/11/2025  
**Version:** 1.0
