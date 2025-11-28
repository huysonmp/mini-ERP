# 📚 Hướng dẫn Git - Từ Cơ bản đến Nâng cao

## 1. Git là gì?

**Git** là hệ thống quản lý phiên bản phân tán (Version Control System) giúp:
- ✅ Theo dõi thay đổi code
- ✅ Làm việc nhóm hiệu quả
- ✅ Backup code an toàn
- ✅ Quay lại phiên bản cũ
- ✅ Phát triển tính năng song song

**Git vs GitHub:**
- **Git:** Phần mềm quản lý version (local)
- **GitHub:** Nền tảng lưu trữ Git repositories (cloud)

---

## 2. Cấu hình Git

### Cấu hình User (Bắt buộc)

```powershell
# Cấu hình tên
git config --global user.name "Nguyen Van A"

# Cấu hình email
git config --global user.email "nguyenvana@gmail.com"

# Kiểm tra cấu hình
git config --list
```

### Cấu hình Editor

```powershell
# Sử dụng VS Code
git config --global core.editor "code --wait"
```

---

## 3. Khái niệm Cơ bản

### Ba vùng trong Git

```
Working Directory → Staging Area → Repository
     (code)            (git add)     (git commit)
```

### Commit

**Commit** = Snapshot của code tại 1 thời điểm
- Hash ID duy nhất
- Author, Date, Message
- Lịch sử thay đổi

---

## 4. Lệnh Git Cơ bản

### Khởi tạo Repository

```powershell
# Tạo repo mới
git init

# Clone repo có sẵn
git clone https://github.com/username/repo-name.git
```

### Thêm và Commit

```powershell
# Xem trạng thái
git status

# Thêm file vào staging
git add file.txt
git add .              # Thêm tất cả

# Commit
git commit -m "Add feature X"

# Add + Commit (file đã tracked)
git commit -am "Update feature X"
```

### Xem Lịch sử

```powershell
# Xem lịch sử commit
git log

# Xem ngắn gọn
git log --oneline

# Xem với graph
git log --oneline --graph --all
```

### Hoàn tác

```powershell
# Bỏ file khỏi staging
git restore --staged file.txt

# Hoàn tác thay đổi (MẤT thay đổi!)
git restore file.txt

# Hoàn tác commit gần nhất
git reset --soft HEAD~1   # Giữ thay đổi
git reset --hard HEAD~1   # MẤT thay đổi!
```

---

## 5. Remote Repository

### Thêm Remote

```powershell
# Thêm remote (GitHub)
git remote add origin https://github.com/username/repo.git

# Xem danh sách remote
git remote -v
```

### Push và Pull

```powershell
# Push lần đầu
git push -u origin main

# Push các lần sau
git push

# Pull code mới
git pull

# Fetch (không merge)
git fetch
```

---

## 6. Branching

### Tạo và Chuyển Branch

```powershell
# Xem danh sách branch
git branch

# Tạo branch mới
git branch feature-login

# Chuyển sang branch
git checkout feature-login

# Tạo và chuyển (1 lệnh)
git checkout -b feature-login
```

### Merge Branch

```powershell
# Chuyển về main
git checkout main

# Merge feature vào main
git merge feature-login

# Xóa branch
git branch -d feature-login
```

---

## 7. Chia sẻ Dự án qua Git

### Tạo Repository trên GitHub

1. Truy cập: https://github.com
2. Click **"+"** → **"New repository"**
3. Nhập tên repo: `oidd-rec1-mini-erp`
4. Chọn Public/Private
5. Click **"Create repository"**

### Đẩy Dự án lên GitHub

```powershell
# 1. Khởi tạo Git
cd "d:\ok\total\cutebaby\Mini ERP"
git init

# 2. Add và commit
git add .
git commit -m "Initial commit: OIDD_Rec1 project"

# 3. Thêm remote
git remote add origin https://github.com/YOUR_USERNAME/oidd-rec1.git

# 4. Push
git branch -M main
git push -u origin main
```

### Clone Dự án

```powershell
# Clone về máy khác
git clone https://github.com/YOUR_USERNAME/oidd-rec1.git

# Di chuyển vào thư mục
cd oidd-rec1
```

---

## 8. Làm việc Nhóm

### Workflow Cơ bản

**Developer A (Owner):**
```powershell
# 1. Tạo repo và push
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/username/project.git
git push -u origin main

# 2. Thêm collaborator trên GitHub
# Settings → Collaborators → Add people
```

**Developer B (Collaborator):**
```powershell
# 1. Clone repo
git clone https://github.com/username/project.git

# 2. Tạo branch mới
git checkout -b feature-dashboard

# 3. Code và commit
git add .
git commit -m "Add dashboard"

# 4. Push branch
git push -u origin feature-dashboard

# 5. Tạo Pull Request trên GitHub
```

**Developer A (Review):**
```powershell
# 1. Pull code mới
git pull

# 2. Review branch
git checkout feature-dashboard

# 3. Merge vào main
git checkout main
git merge feature-dashboard
git push
```

---

## 9. Best Practices

### Commit thường xuyên
✅ Commit mỗi khi hoàn thành 1 task nhỏ
❌ Đừng commit 1 lần sau 1 tuần

### Viết commit message rõ ràng
```
✅ Add user login feature
✅ Fix bug in payment calculation
✅ Update database schema

❌ update
❌ fix
❌ changes
```

### Sử dụng .gitignore

```gitignore
# Python
__pycache__/
*.pyc
venv/
.env

# Flutter
.dart_tool/
build/

# Database
*.db
*.sqlite

# IDE
.vscode/
.idea/

# Logs
*.log
```

### Không commit file nhạy cảm
❌ Password, API keys, .env files
✅ Dùng .env.example thay thế

---

## 10. Troubleshooting

### Conflict khi merge

```powershell
# 1. Merge gặp conflict
git merge feature-branch

# 2. Mở file, sửa conflict
# <<<<<<< HEAD
# Code của bạn
# =======
# Code người khác
# >>>>>>> feature-branch

# 3. Add và commit
git add .
git commit -m "Resolve conflict"
```

### Push bị reject

```powershell
# Pull trước khi push
git pull
git push

# Hoặc pull với rebase
git pull --rebase
git push
```

---

## 11. Cheat Sheet

### Setup
```powershell
git config --global user.name "Name"
git config --global user.email "email@example.com"
```

### Cơ bản
```powershell
git init                    # Tạo repo
git clone <url>             # Clone repo
git status                  # Xem trạng thái
git add .                   # Thêm tất cả
git commit -m "message"     # Commit
git log --oneline           # Xem lịch sử
```

### Branch
```powershell
git branch                  # Xem branch
git checkout -b <name>      # Tạo và chuyển branch
git merge <branch>          # Merge
git branch -d <name>        # Xóa branch
```

### Remote
```powershell
git remote add origin <url> # Thêm remote
git push -u origin main     # Push lần đầu
git push                    # Push
git pull                    # Pull
```

---

## 12. Ví dụ: OIDD_Rec1 Project

### Setup Git

```powershell
cd "d:\ok\total\cutebaby\Mini ERP"
git init
git add .
git commit -m "Initial commit: OIDD_Rec1 Mini ERP

- Add URS documentation
- Add setup scripts
- Project structure"

git remote add origin https://github.com/YOUR_USERNAME/oidd-rec1.git
git push -u origin main
```

### Workflow hàng ngày

```powershell
# Sáng: Pull code mới
git pull

# Làm việc: Commit thường xuyên
git add .
git commit -m "Add feature X"

# Chiều: Push code
git push
```

---

## 📚 Tài liệu tham khảo

- **Git Docs:** https://git-scm.com/doc
- **GitHub Guides:** https://guides.github.com/
- **Learn Git:** https://learngitbranching.js.org/

---

**Created by:** Cascade AI  
**Date:** 24/11/2025  
**For:** OIDD_Rec1 Mini ERP Project
