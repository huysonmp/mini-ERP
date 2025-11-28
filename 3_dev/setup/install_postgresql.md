# Hướng dẫn cài đặt PostgreSQL 15+

## Bước 1: Download PostgreSQL

1. Truy cập: https://www.postgresql.org/download/windows/
2. Click "Download the installer"
3. Chọn version **15.x** hoặc **16.x** (64-bit)
4. Download file `.exe` (~300MB)

## Bước 2: Cài đặt

1. **Chạy file installer** (double-click)
2. Click **Next**
3. **Installation Directory:** Giữ mặc định `C:\Program Files\PostgreSQL\15`
4. **Select Components:** Chọn tất cả
   - [x] PostgreSQL Server
   - [x] pgAdmin 4
   - [x] Stack Builder
   - [x] Command Line Tools
5. **Data Directory:** Giữ mặc định `C:\Program Files\PostgreSQL\15\data`
6. **Password:** Nhập password cho user `postgres`
   - ⚠️ **QUAN TRỌNG:** Nhớ password này!
   - Gợi ý: `postgres123` (cho development)
7. **Port:** Giữ mặc định `5432`
8. **Locale:** Chọn `Vietnamese_Vietnam.1258`
9. Click **Next** → **Next** → **Finish**

## Bước 3: Verify Installation

Mở PowerShell và chạy:

```powershell
# Check version
psql --version

# Should show: psql (PostgreSQL) 15.x
```

## Bước 4: Test Connection

```powershell
# Connect to PostgreSQL
psql -U postgres

# Enter password when prompted
# Should see: postgres=#

# Test query
SELECT version();

# Exit
\q
```

## Bước 5: Create Database

```sql
-- Open pgAdmin 4 or psql
-- Create database for OIDD_Rec1

CREATE DATABASE oidd_rec1;

-- Connect to database
\c oidd_rec1

-- Create extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm";

-- Verify
SELECT * FROM pg_extension;
```

## Troubleshooting

### Issue: psql not found

**Solution:** Thêm PostgreSQL vào PATH

1. Mở **System Properties** → **Environment Variables**
2. Trong **System variables**, tìm **Path**
3. Click **Edit** → **New**
4. Thêm: `C:\Program Files\PostgreSQL\15\bin`
5. Click **OK** → **OK** → **OK**
6. Restart terminal

### Issue: Connection refused

**Solution:** Start PostgreSQL service

```powershell
# Check service status
Get-Service -Name postgresql*

# Start service
Start-Service postgresql-x64-15

# Or via services.msc
services.msc
# Find "postgresql-x64-15"
# Right-click → Start
```

### Issue: Password authentication failed

**Solution:** Reset password

1. Mở pgAdmin 4
2. Right-click **PostgreSQL 15** → **Properties**
3. Tab **Connection** → Nhập password mới
4. Click **Save**

---

## Next Steps

After PostgreSQL is installed:

1. ✅ Create database `oidd_rec1`
2. ✅ Install Python packages
3. ✅ Run database migrations
4. ✅ Start development!
