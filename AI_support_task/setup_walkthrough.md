# 🛠️ Hướng Dẫn Cài Đặt Chi Tiết: The Trinity Board AI

Tài liệu này sẽ cầm tay chỉ việc bạn thiết lập hệ thống từ A-Z.

## 🟢 PHẦN 1: THIẾT LẬP "BỘ NÃO" (Trên AI Studio)
*Mục tiêu: Dạy cho AI biết nó là ai và cách làm việc.*

1.  **Mở file:** `1_system_instruction.md` trong thư mục `AI_support_task`.
    *   *Mẹo: Nhấn `Ctrl+A` -> `Ctrl+C` để copy toàn bộ.*
2.  **Truy cập:** [Google AI Studio](https://aistudio.google.com/).
3.  **Tạo mới:** Nhấn nút **Create New** ở góc trái trên -> Chọn **Chat Prompt**.
4.  **Dán "Bộ não":**
    *   Nhìn sang cột bên phải (hoặc trái tùy giao diện), tìm ô **System Instructions**.
    *   Dán (`Ctrl+V`) toàn bộ nội dung file 1 vào đó.
    *   *Lưu ý: Nếu ô này bị ẩn, hãy tìm biểu tượng "Slide controls" hoặc "System instructions" để mở ra.*
5.  **Lưu:** Đặt tên cho prompt này là "Trinity Board" (bằng cách click vào tiêu đề `Untitled Prompt`).

---

## 🟡 PHẦN 2: THIẾT LẬP DỮ LIỆU (Trên Google Sheet)
*Mục tiêu: Tạo nơi chứa công việc hàng ngày.*

1.  **Mở file:** `3_sample_data.csv` (dữ liệu mẫu).
    *   *Copy toàn bộ nội dung.*
2.  **Tạo Sheet mới:** Vào [sheet.new](https://sheet.new).
3.  **Dán dữ liệu:**
    *   Click vào ô **A1**.
    *   Dán vào.
    *   Vào menu **Data** -> **Split text to columns** (để tách thành các cột).
4.  **Sửa cột (QUAN TRỌNG):**
    *   Đảm bảo bạn có cột **Domain** (Work, Home, Self, Community).
    *   Đảm bảo có cột **Priority** và **Weight**.
    *   Đặt tên Sheet này là `Tasks`.

---

## 🔴 PHẦN 3: TỰ ĐỘNG HÓA (Google Apps Script - *Nâng cao*)
*Mục tiêu: Tạo nút bấm "🤖 Trinity AI" trên Sheet để không phải copy thủ công.*

1.  **Mở Script Editor:**
    *   Tại Google Sheet của bạn -> Vào menu **Extensions** -> **Apps Script**.
2.  **Mở file Code:** `4_google_apps_script.js`.
    *   Copy toàn bộ code mới nhất (Phiên bản v3).
3.  **Dán Code:**
    *   Trong cửa sổ Apps Script, xóa trắng file `Code.gs` mặc định.
    *   Dán code vừa copy vào.
4.  **Lấy API Key (Chìa khóa):**
    *   Quay lại [Google AI Studio](https://aistudio.google.com/app/apikey).
    *   Nhấn **Create API Key**.
    *   Copy đoạn mã đó (ví dụ: `AIzaSyD...`).
5.  **Cấu hình API:**
    *   Quay lại tab Apps Script.
    *   Tìm dòng 10: `const GEMINI_API_KEY = 'PASTE_YOUR_API_KEY_HERE';`
    *   Thay chữ `PASTE_YOUR_API_KEY_HERE` bằng key của bạn.
6.  **Lưu & Chạy:**
    *   Nhấn biểu tượng đĩa mềm 💾 để Lưu.
    *   Nhấn nút **Run** (chọn hàm `onOpen`).
    *   Google sẽ hiện bảng hỏi quyền -> Chọn **Review permissions** -> Chọn email -> **Advanced** -> **Go to ... (unsafe)** -> **Allow**.
7.  **Tận hưởng:**
    *   Tắt tab Script, quay lại Google Sheet.
    *   F5 (Reload) lại trang.
    *   Bạn sẽ thấy menu **🤖 Trinity AI** xuất hiện!

---

## ✅ CHECKLIST HOÀN THÀNH

*   [ ] Đã có Prompt "Trinity Board" trên AI Studio?
*   [ ] Đã có Google Sheet với các cột đúng chuẩn?
*   [ ] (Tùy chọn) Đã có menu "Trinity AI" trên Sheet?

*Gặp khó khăn ở bước nào, hãy nhắn lại tôi nhé!*
