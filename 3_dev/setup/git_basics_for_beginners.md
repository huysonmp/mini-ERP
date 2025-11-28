# 🎯 Git & SourceTree - Hành động Cốt lõi cho Người Mới

## 📌 Triết lý: Chỉ học 20% để làm được 80% công việc

Với người mới như bạn, **đừng cố học hết mọi lệnh Git**. Hãy tập trung vào **4 hành động cốt lõi** mà bạn sẽ lặp đi lặp lại 90% thời gian.

---

## 🔄 4 Hành động Cốt lõi (The Golden Loop)

### 1️⃣ FILE STATUS & STAGE (Kiểm hàng & Đóng gói)

**Trên SourceTree:**
- Tab **File Status** (sidebar trái)
- Bạn sẽ thấy 2 khu vực:
  - **Unstaged files** (phía dưới): File bạn vừa sửa
  - **Staged files** (phía trên): File chuẩn bị commit

**Hành động:**
- Tích chọn file → Bấm dấu **+** (hoặc **Stage All**)
- File sẽ chuyển từ dưới lên trên

**Ý nghĩa:**
- Giống như **chọn hàng bỏ vào thùng carton**
- Bạn xác nhận: *"Mấy file này code ngon rồi, chuẩn bị lưu"*

**Khi nào dùng:**
- Sau khi code xong 1 tính năng nhỏ
- Trước khi commit

**Ví dụ thực tế:**
```
Bạn vừa tạo xong file:
- backend/api/upload.py
- backend/api/products.py

→ Vào File Status
→ Stage cả 2 file
→ Chuẩn bị commit
```

---

### 2️⃣ COMMIT (Dán băng dính & Dán tem)

**Trên SourceTree:**
- Nút **Commit** (góc phải dưới)
- Ô nhập text: Commit message

**Hành động:**
1. Viết message: "Add Excel upload API"
2. Bấm **Commit**

**Ý nghĩa:**
- Đây là **"Điểm lưu game" (Save Point)**
- Git đóng gói thùng hàng, dán tem niêm phong
- Nếu sau này code lỗi, bạn quay lại đúng thời điểm này

**Quy tắc vàng:**
✅ **Commit thường xuyên** (mỗi 30-60 phút)
✅ **Message rõ ràng**: "Add login form", "Fix bug in payment"
❌ **Đừng**: "update", "fix", "changes"

**Khi nào commit:**
- ✅ Hoàn thành 1 tính năng nhỏ
- ✅ Sửa xong 1 bug
- ✅ Trước khi nghỉ trưa/tan làm
- ❌ Đừng đợi cả tuần mới commit 1 lần!

**Ví dụ message tốt:**
```
✅ Add Excel import for Products
✅ Fix validation error in customer form
✅ Update dashboard chart colors
✅ Remove unused imports

❌ update
❌ fix bug
❌ changes
❌ asdfasdf
```

---

### 3️⃣ PUSH (Gửi hàng đi kho tổng)

**Trên SourceTree:**
- Nút **Push** trên thanh công cụ
- Có số hiển thị: "↑1" (1 commit chưa push)

**Hành động:**
- Bấm **Push**
- Chọn branch (thường là `main`)
- Bấm **OK**

**Ý nghĩa:**
- **Backup lên Cloud** (GitHub/GitLab)
- Nếu máy tính cháy, ổ cứng hỏng → Code vẫn còn
- Nếu làm nhóm → Người khác thấy code của bạn

**Khi nào push:**
- ✅ Cuối ngày làm việc
- ✅ Sau khi commit 3-5 lần
- ✅ Trước khi tắt máy
- ✅ Khi hoàn thành 1 tính năng lớn

**Lưu ý:**
- Push thường xuyên = An toàn
- Đừng giữ code trên máy local quá lâu

---

### 4️⃣ DISCARD (Hủy đơn / Hoàn tác)

**Trên SourceTree:**
- Chuột phải vào file trong **Unstaged files**
- Chọn **Discard** (hoặc **Reset**)

**Ý nghĩa:**
- **"Nút hối hận"**
- Xóa sạch những thay đổi chưa commit
- Trả file về trạng thái lần commit gần nhất

**Khi nào dùng:**
- ❌ Code sai bét nhè, muốn bỏ hết
- ❌ Xóa nhầm code quan trọng
- ❌ Thử nghiệm thất bại, muốn quay lại

**⚠️ CẢNH BÁO:**
- Discard = **XÓA VĨNH VIỄN** thay đổi chưa commit
- Không thể hoàn tác được!
- Hãy cẩn thận trước khi bấm

---

## 🔄 Quy trình làm việc hàng ngày (Daily Workflow)

```
┌─────────────────────────────────────────────────────┐
│  1. CODE (VS Code)                                  │
│     - Viết code, sửa file                           │
│     - Test chạy thử                                 │
└──────────────────┬──────────────────────────────────┘
                   ↓
┌─────────────────────────────────────────────────────┐
│  2. CHECK (SourceTree → File Status)                │
│     - Xem mình vừa sửa file nào                     │
│     - Review thay đổi                               │
└──────────────────┬──────────────────────────────────┘
                   ↓
┌─────────────────────────────────────────────────────┐
│  3. STAGE (Stage All)                               │
│     - Chọn file cần commit                          │
│     - Bỏ vào "thùng hàng"                           │
└──────────────────┬──────────────────────────────────┘
                   ↓
┌─────────────────────────────────────────────────────┐
│  4. COMMIT (Commit button)                          │
│     - Viết message rõ ràng                          │
│     - Lưu điểm save                                 │
└──────────────────┬──────────────────────────────────┘
                   ↓
┌─────────────────────────────────────────────────────┐
│  5. PUSH (Push button)                              │
│     - Đẩy lên GitHub                                │
│     - Backup an toàn                                │
└─────────────────────────────────────────────────────┘
```

**Lặp lại vòng này mỗi 1-2 giờ!**

---

## 📊 Các Tab quan trọng trong SourceTree

### 1. File Status (Quan trọng nhất ⭐⭐⭐)
- Xem file nào đã thay đổi
- Stage/Unstage files
- Viết commit message
- Commit

**Dùng 90% thời gian ở đây!**

### 2. History (Xem lịch sử ⭐⭐)
- Xem danh sách commit
- Graph trực quan
- Click vào commit → Xem thay đổi chi tiết

**Khi nào dùng:**
- Muốn xem mình đã làm gì
- Tìm lại code cũ
- Review công việc

### 3. Branches (Nhánh - Nâng cao ⭐)
- Tạo branch mới
- Chuyển branch
- Merge branch

**Chưa cần quan tâm ngay!** (Học sau khi thành thạo 4 hành động cốt lõi)

---

## 🎯 Mẹo cho người mới

### 1. Commit Message Template

```
[Type] Short description

Examples:
✅ [Add] Excel upload API
✅ [Fix] Validation error in customer form
✅ [Update] Dashboard chart colors
✅ [Remove] Unused imports
✅ [Refactor] Clean up database queries
```

### 2. Tần suất Commit lý tưởng

```
Quá ít:                    Vừa phải:              Quá nhiều:
❌ 1 commit/tuần           ✅ 5-10 commits/ngày   ⚠️ 50 commits/ngày
                                                  (Mỗi dòng 1 commit)
```

### 3. Khi nào Push?

```
Sáng:     Code → Commit → Commit → Commit → PUSH
Trưa:     Code → Commit → Commit → PUSH
Chiều:    Code → Commit → Commit → Commit → PUSH
Tối:      PUSH (Đảm bảo backup)
```

### 4. Đừng sợ sai!

- Miễn là đã **Commit**, bạn luôn quay lại được
- Git = Máy thời gian cho code
- Hãy commit thật nhiều, đừng ngại!

---

## ⚠️ 5 Lỗi thường gặp của người mới

### 1. Quên Commit thường xuyên
❌ **Sai:** Code cả tuần, commit 1 lần
✅ **Đúng:** Mỗi 1-2 giờ commit 1 lần

### 2. Commit message không rõ ràng
❌ **Sai:** "update", "fix", "changes"
✅ **Đúng:** "Add login form", "Fix payment bug"

### 3. Quên Push
❌ **Sai:** Commit nhiều nhưng không push
✅ **Đúng:** Push ít nhất 1 lần/ngày

### 4. Discard nhầm
❌ **Sai:** Bấm Discard mà không suy nghĩ
✅ **Đúng:** Kiểm tra kỹ trước khi Discard

### 5. Commit file rác
❌ **Sai:** Commit cả `.env`, `__pycache__`, `node_modules`
✅ **Đúng:** Dùng `.gitignore` (đã có sẵn trong dự án)

---

## 🚀 Bài tập thực hành

### Bài 1: Initial Commit (Bây giờ!)
1. Mở SourceTree
2. Add dự án: `d:\ok\total\cutebaby\Mini ERP`
3. Vào File Status
4. Stage All
5. Message: "Initial commit: Setup URS and environment guides"
6. Commit

### Bài 2: Thử sửa file
1. Mở file `README.md` trong VS Code
2. Thêm 1 dòng: "Test commit"
3. Save file
4. Vào SourceTree → File Status
5. Thấy `README.md` trong Unstaged files
6. Stage → Commit với message "Test: Update README"

### Bài 3: Thử Discard
1. Mở file `README.md`
2. Xóa hết nội dung (Ctrl+A, Delete)
3. Save
4. Vào SourceTree → File Status
5. Chuột phải vào `README.md` → Discard
6. Quay lại VS Code → File đã trở lại bình thường!

---

## 📚 Khi nào học thêm?

Sau khi thành thạo 4 hành động cốt lõi (1-2 tuần), bạn có thể học:

**Tuần 3-4:**
- Branch (Tạo nhánh phát triển riêng)
- Merge (Gộp nhánh)

**Tuần 5-6:**
- Pull (Kéo code từ remote)
- Fetch (Kiểm tra updates)

**Tuần 7-8:**
- Stash (Cất code tạm thời)
- Cherry-pick (Lấy 1 commit cụ thể)

**Nhưng bây giờ:** Chỉ cần 4 hành động cốt lõi là đủ!

---

## 🎓 Tóm tắt 1 câu

> **"Code → Stage → Commit (với message rõ ràng) → Push (cuối ngày)"**

Lặp lại vòng này mỗi ngày, bạn sẽ thành thạo Git trong 1 tuần!

---

**Created by:** Cascade AI  
**Date:** 25/11/2025  
**For:** OIDD_Rec1 Mini ERP Project  
**Target:** Junior Developer (1-2 years experience)
