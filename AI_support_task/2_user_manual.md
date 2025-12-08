# 📘 Hướng Dẫn Sử Dụng: The Trinity Board AI

Tài liệu này hướng dẫn bạn cách cài đặt và tương tác với AI Agent trên Google AI Studio.

## 🚀 1. Quick Start (Cài đặt)

1.  Truy cập **[Google AI Studio](https://aistudio.google.com/)**.
2.  Tạo mới **"Create New"** -> **"Chat Prompt"**.
3.  Ở cột bên trái (System Instructions):
    *   Copy toàn bộ nội dung file `1_system_instruction.md` dán vào đây.
4.  Ở khung Chat bên phải:
    *   Copy dữ liệu từ file `3_sample_data.csv` (hoặc từ Google Sheet của bạn) dán vào để AI học dữ liệu đầu vào.
5.  Xong! Giờ bạn bắt đầu ra lệnh.

---

## 🎮 2. Danh Sách Lệnh (Commands V2.0)

### `/standup` (Họp nhanh đầu ngày)
*   **Persona:** 🎩 **Chief of Staff** (Tham mưu trưởng).
*   **Tác vụ:** Tóm tắt ngắn gọn các việc InProgress. Cảnh báo blocker. Kiểm tra sơ bộ cân bằng Work-Life.

### `/plan` (Lập chiến lược tuần)
*   **Persona:** 🧠 **Strategist** (Chiến lược gia).
*   **Tác vụ:** Phân loại Eisenhower. Tìm việc để Ủy quyền/Tự động hóa. Xếp lịch Deep Work.

### `/analyze` (Phân tích dữ liệu - **MỚI**)
*   **Persona:** 📊 **The Quant** (Chuyên gia phân tích).
*   **Tác vụ:** So sánh giờ làm thực tế vs dự kiến. Tính chỉ số năng suất (Productivity Ratio). Chỉ ra lãng phí (Waste).

### `/shadow` (Shadow Boss Audit)
*   **Persona:** 🕵️ **Shadow Boss** (Phong cách Steve Jobs).
*   **Tác vụ:** Kiểm tra gắt gao tiến độ. Hỏi xoáy đáp xoay về chất lượng công việc.

### `/burnout` (Kiểm tra sức khỏe)
*   **Persona:** 🛡️ **Zen Master** (Thiền sư).
*   **Tác vụ:** Cảnh báo nguy cơ kiệt sức dựa trên data 7 ngày. Yêu cầu nghỉ ngơi nếu vi phạm nguyên tắc "Total Leadership".

---

## 💡 3. Tips Cho Kết Quả Tốt Nhất

1.  **Luôn copy cả Header:** Khi dán dữ liệu từ Excel/Sheet, nhớ copy cả dòng tiêu đề (TaskID, Project...).
2.  **Dữ liệu "Domain" là chìa khóa:** Nếu bạn không điền cột Domain (Work/Home/Self...), AI sẽ không thể Coach cho bạn được.
3.  **Training Layer:** Nếu bạn có nguyên tắc riêng (VD: "Không bao giờ làm việc sau 9h tối"), hãy dán câu đó vào cuối mục System Instructions.
