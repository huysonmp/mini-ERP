# 📘 6. Best Practices: Nghệ Thuật Quản Lý Công Việc & Đội Nhóm

Để hệ thống AI "The Trinity Board" hoạt động hiệu quả, công nghệ chỉ chiếm 20%. **80% còn lại nằm ở tư duy (Mindset) và kỷ luật nhập liệu (Input) của bạn.**

Dưới đây là đúc kết các thực hành tốt nhất (Best Practices) dành cho Leader.

---

## 🌟 PHẦN 1: TƯ DUY QUẢN TRỊ (MINDSET)

### 1. Nguyên tắc "Total Leadership" (4 Trụ Cột)
*   **Đừng chỉ quản lý công việc:** Cuộc đời không chỉ có `Work`. Hãy quản lý cả `Home`, `Self`, `Community`.
*   **Four-Way Win:** Tìm những giải pháp giúp bạn thắng ở cả 4 mặt trận.
    *   *Ví dụ:* Dắt con đi chạy bộ = Thắng ở `Home` (gần con) + Thắng ở `Self` (sức khỏe).

### 2. Nguyên tắc GTD (Getting Things Done)
*   **Capture Everything:** Đừng giữ việc trong đầu. Hãy đổ tất cả vào Google Sheet.
*   **Não dùng để tư duy, không phải để nhớ:** Để AI (Apps Script) lo phần "nhớ" và "nhắc".

### 3. Nguyên tắc Eisenhower (Ưu tiên)
*   **Quan trọng vs Gấp:**
    *   AI sẽ giúp bạn lọc ra những việc **Quan trọng nhưng không Gấp** (Deep Work) - đây là nơi tạo ra giá trị lớn nhất (Strategy, Learning).
    *   Đừng để bị cuốn vào những việc **Gấp nhưng không Quan trọng** (Email, Chat).

---

## 🔑 PHẦN 2: ĐẦU VÀO QUAN TRỌNG (KEY INPUTS)

AI thông minh đến mấy cũng chết nếu dữ liệu rác ("Garbage In, Garbage Out"). Dưới đây là 5 trường dữ liệu **SỐNG CÒN**:

| Input (Cột) | Tại sao quan trọng? | Mẹo nhập liệu |
| :--- | :--- | :--- |
| **Domain** | Để AI biết bạn có đang bỏ bê gia đình/bản thân không. | Luôn tự hỏi: "Việc này thuộc về ai/trụ cột nào?" |
| **Priority** | Để AI xếp lịch "The Big Rocks" (đá tảng) trước. | Chỉ tối đa **3 việc High** mỗi ngày. Nếu tất cả đều High, không có gì là High cả. |
| **Weight (1-10)** | Để AI phân xử khi có xung đột (Conflict). | `10` = Sống chết phải làm. `8` = Rất quan trọng. `5` = Bình thường. |
| **EstHours** | Để AI tính toán tải trọng (Workload). | Đừng lạc quan. Nếu nghĩ 1h, hãy điền `1.5` (buffer time). |
| **DueDate** | Để AI cảnh báo rủi ro (Shadow Boss). | Set deadline thật (Real), đừng set deadline ảo để tự lừa mình. |

---

## 🤝 PHẦN 3: QUẢN LÝ ĐỘI NHÓM (TEAM)

Khi áp dụng hệ thống này cho 10 cửa hàng của bạn:

1.  **Một Sheet Tổng (Master Sheet):**
    *   Leader (Bạn) nắm Master Sheet.
    *   Mỗi Store Manager có một Sheet con, dùng Apps Script đổ dữ liệu về Master Sheet.

2.  **Văn hóa "Check-in" (Daily Standup):**
    *   Thay vì họp 1 tiếng, mỗi nhân viên dùng lệnh `/standup` với AI để báo cáo nhanh 3 dòng.
    *   Bạn chỉ cần đọc bản tổng hợp của AI (Persona: Chief of Staff).

3.  **Kỷ luật dữ liệu:**
    *   Thưởng cho nhân viên nhập liệu đúng/đủ.
    *   Phạt nếu để `Status: InProgress` quá 3 ngày mà không có update.

---

## 🚀 QUY TRÌNH HÀNG NGÀY (RITUALS)

1.  **07:00 AM - Morning Briefing:** Chạy `/standup` để xem hôm nay "bộ 3 tham mưu" khuyên gì.
2.  **09:00 AM - Deep Work:** Chọn 1 task `High Priority` + `Weight 10` để "nuốt chửng" nó.
3.  **04:00 PM - Shadow Check:** Chạy `/shadow` để xem có bị trễ tiến độ không.
4.  **09:00 PM - Shut Down:** Review nhanh, cập nhật `ActualHours`. Tắt máy để thắng ở `Home` và `Self`.

*Hãy in tài liệu này dán lên bàn làm việc!*
