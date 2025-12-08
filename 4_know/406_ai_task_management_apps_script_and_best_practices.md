# Google Apps Script Cho Bảng Quản Lý Công Việc & Best Practices

File này bổ sung cho `405_ai_assisted_task_management_guide.md` với:

- Cột **`Weight` (1–10)** cho bảng `Tasks`.
- Bộ tính năng Google Apps Script để tạo **menu / nút bấm sinh prompt AI** trực tiếp trong Google Sheet.
- Tổng hợp **các thực hành tốt nhất** (best practices) khi quản lý công việc cá nhân/dự án.

---

## 1. Cập Nhật Cấu Trúc Bảng `Tasks` (Thêm `Weight`)

### 1.1. Ý nghĩa `Weight`

- `Priority` (High/Medium/Low) = **nhóm ưu tiên thô** (quan trọng &/hoặc gấp).
- `Weight` (1–10) = **điểm chi tiết hơn** trong từng nhóm Priority.
  - `10` = cực kỳ quan trọng, gần như không được phép bỏ.
  - `7–9` = rất quan trọng.
  - `4–6` = quan trọng vừa.
  - `1–3` = việc nhỏ, tùy làm.

### 1.2. Cột liên quan (tóm tắt)

| Column | Ý nghĩa ngắn |
|--------|--------------|
| `Priority` | High/Medium/Low – nhóm ưu tiên chính |
| `Weight` | Điểm 1–10 – mức độ quan trọng chi tiết |
| `EstHours` | Thời gian ước lượng để làm |
| `DueDate` | Hạn chót |

Khi AI lập kế hoạch:
- So sánh trước theo **Priority**.
- Trong cùng Priority, sắp xếp theo **Weight giảm dần**.
- Sau đó cân nhắc **DueDate** (gần hơn lên trước) và **EstHours** (fit vào quỹ thời gian).

---

## 2. Mục Tiêu Apps Script

Google Apps Script sẽ giúp:

- Thêm **menu "AI Assistant"** trong Google Sheet.
- Mỗi menu item (hoặc nút bấm trong sheet) mở **một dialog chứa prompt đã sinh sẵn**, kèm **CSV của vùng đang chọn**.
- Bạn chỉ cần **bôi đen vùng dữ liệu (bao gồm header) → bấm menu → copy prompt** rồi dán vào ChatGPT/AI.

Các nhóm chức năng tương ứng với phần 2 và 3 trong file 405:

1. **Summary & Focus Today** – Tóm tắt, chọn việc nên tập trung.
2. **Plan Next 3 Days** – Lập kế hoạch ngắn hạn dùng Priority + Weight.
3. **Overdue & Risk** – Phát hiện việc trễ và rủi ro.
4. **Reminders Today** – Nhắc việc dựa trên `NeedReminder` & `DueDate`.
5. **Optimize System** – Gợi ý cải thiện hệ thống task.

---

## 3. Hướng Dẫn Gắn Apps Script Vào Google Sheet

1. Mở Google Sheet chứa bảng `Tasks`.
2. Vào menu: **Extensions → Apps Script**.
3. Xóa mọi code mặc định trong `Code.gs` (nếu có).
4. Dán đoạn script ở mục 4 vào.
5. Nhấn **Save** (Ctrl+S) và đặt tên project, ví dụ: `AI Task Assistant`.
6. Chạy hàm `onOpen` lần đầu (biểu tượng ▶, chọn hàm `onOpen`) → Google sẽ yêu cầu **Authorize**.
7. Reload lại Google Sheet, bạn sẽ thấy menu **"AI Assistant"** mới.
8. (Tuỳ chọn) Tạo các **nút bấm** trong sheet → **Insert → Drawing / Image** → Assign script tương ứng (`showSummaryPrompt`, `showPlanningPrompt`, ...).

> Lưu ý: Khi dùng nút/menu, hãy **chọn vùng dữ liệu có cả header** (hàng tiêu đề) trước khi bấm.

---

## 4. Mã Google Apps Script Mẫu

### 4.1. Cấu hình chung

```javascript
/**
 * Cấu hình cơ bản
 */
const TASK_SHEET_NAME = 'Tasks';
```

### 4.2. Tạo menu "AI Assistant"

```javascript
function onOpen() {
  const ui = SpreadsheetApp.getUi();
  ui.createMenu('AI Assistant')
    .addItem('1. Summary & Focus Today', 'showSummaryPrompt')
    .addItem('2. Plan Next 3 Days', 'showPlanningPrompt')
    .addItem('3. Overdue & Risks', 'showOverduePrompt')
    .addItem('4. Reminders Today', 'showReminderPrompt')
    .addItem('5. Optimize System', 'showOptimizePrompt')
    .addToUi();
}
```

### 4.3. Helper: Lấy CSV từ vùng đang chọn

- Yêu cầu: bạn **chọn vùng có header ở hàng đầu** (ví dụ: A1:R10) trước khi bấm menu.
- Hàm `getSelectedCsv_()` sẽ chuyển vùng đó thành CSV đơn giản.

```javascript
function getSelectedCsv_() {
  const sheet = SpreadsheetApp.getActiveSheet();
  const range = sheet.getActiveRange();
  if (!range) {
    throw new Error('Hãy chọn vùng dữ liệu (bao gồm header) trước.');
  }

  const values = range.getValues();
  // Chuyển từng dòng thành CSV đơn giản (phân tách bằng dấu phẩy)
  const lines = values.map(row => row.map(String).map(v => v.replace(/"/g, '""')).map(v =>
    /[",\n]/.test(v) ? `"${v}"` : v
  ).join(','));

  return lines.join('\n');
}
```

### 4.4. Helper: Hiển thị dialog chứa prompt

```javascript
function showPromptDialog_(title, promptText) {
  // Escape HTML để hiển thị an toàn trong textarea
  const escapeHtml = (text) => text
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;');

  const htmlContent = `
    <div style="font-family: Arial, sans-serif; font-size: 13px;">
      <p><b>Cách dùng:</b> Nhấn Ctrl+A trong ô dưới để chọn toàn bộ, Ctrl+C để copy rồi dán vào ChatGPT/AI.</p>
      <textarea style="width:100%; height:320px; white-space:pre;">
${escapeHtml(promptText)}
      </textarea>
    </div>
  `;

  const html = HtmlService.createHtmlOutput(htmlContent)
    .setWidth(700)
    .setHeight(450);

  SpreadsheetApp.getUi().showModalDialog(html, title);
}
```

### 4.5. Các hàm sinh prompt cụ thể

> Mỗi hàm sẽ: (1) Lấy CSV vùng chọn, (2) Lắp vào template prompt tương ứng (đã tính tới `Weight`), (3) Gọi `showPromptDialog_`.

#### 4.5.1. Summary & Focus Today

```javascript
function showSummaryPrompt() {
  const csv = getSelectedCsv_();
  const prompt = `Bạn là trợ lý quản lý công việc cho tôi.

Tôi gửi bạn dữ liệu task ở dạng CSV, với các cột:
TaskID,Project,Title,Description,Owner,Status,Priority,Weight,Category,CreatedAt,DueDate,EstHours,ActualHours,Dependencies,Tags,NeedReminder,ReminderDaysBefore,AI_Notes

Dữ liệu:
${csv}

Yêu cầu:
1) Tóm tắt ngắn gọn các công việc đang ở Status = "InProgress".
2) Nhóm theo Project và liệt kê số lượng task mỗi nhóm.
3) Dựa trên Priority và Weight (1–10, số càng lớn càng quan trọng), gợi ý 3–5 việc quan trọng nhất tôi nên tập trung hôm nay.
4) Nếu cần, đề xuất cập nhật AI_Notes cho các task đó.
`;

  showPromptDialog_('AI Prompt - Summary & Focus', prompt);
}
```

#### 4.5.2. Plan Next 3 Days

```javascript
function showPlanningPrompt() {
  const csv = getSelectedCsv_();
  const prompt = `Bạn là trợ lý lập kế hoạch công việc cá nhân.

Dưới đây là danh sách task của tôi ở dạng CSV (các cột giống nhau như trên, có Priority và Weight 1–10).
Tôi có thể làm tối đa 6 giờ/ngày.

Dữ liệu:
${csv}

Hãy:
1) Lọc các task có Status thuộc {"Todo", "InProgress"} và Priority thuộc {"High", "Medium"}.
2) Xếp mức độ quan trọng bằng cách kết hợp Priority (High > Medium > Low) và Weight (cùng Priority thì Weight lớn hơn đứng trước).
3) Tạo kế hoạch chi tiết cho 3 ngày tới, với các cột: Ngày, Khung giờ, TaskID, Title, EstHours, Lý do sắp xếp.
4) Đảm bảo tổng EstHours mỗi ngày không quá 6 giờ.
5) Đề xuất nội dung cập nhật AI_Notes cho từng TaskID (trả về bảng TaskID,AI_Notes).
`;

  showPromptDialog_('AI Prompt - Plan Next 3 Days', prompt);
}
```

#### 4.5.3. Overdue & Risks

```javascript
function showOverduePrompt() {
  const csv = getSelectedCsv_();
  const prompt = `Bạn là trợ lý theo dõi tiến độ.

Dữ liệu task của tôi ở dạng CSV (có DueDate, Status, Priority, Weight) như dưới đây:
${csv}

Hôm nay là: [ĐIỀN NGÀY HIỆN TẠI THEO ĐỊNH DẠNG YYYY-MM-DD].

Hãy:
1) Liệt kê tất cả các task đã quá hạn (DueDate < hôm nay) mà Status khác "Done".
2) Với mỗi task trễ hạn, gợi ý một hành động cụ thể: "Làm ngay", "Đàm phán lùi deadline", hoặc "Chia nhỏ task" (ưu tiên các task có Priority = High hoặc Weight ≥ 8).
3) Tạo bảng đề xuất cập nhật AI_Notes cho từng task trễ hạn.
`;

  showPromptDialog_('AI Prompt - Overdue & Risks', prompt);
}
```

#### 4.5.4. Reminders Today

```javascript
function showReminderPrompt() {
  const csv = getSelectedCsv_();
  const prompt = `Bạn là hệ thống nhắc việc cá nhân.

Dữ liệu task ở dạng CSV (có NeedReminder, ReminderDaysBefore, DueDate, Priority, Weight) như dưới đây:
${csv}

Hôm nay là: [YYYY-MM-DD].

Hãy:
1) Xác định các task cần được nhắc hôm nay theo logic:
   - NeedReminder = "Yes".
   - DueDate - hôm nay = ReminderDaysBefore (tính theo số ngày).
2) Sắp xếp danh sách nhắc việc theo Priority (High > Medium > Low), sau đó theo Weight giảm dần.
3) Cho tôi một danh sách nhắc việc dạng ngắn gọn.
4) Soạn sẵn nội dung tin nhắn (text) mà tôi có thể gửi cho chính mình hoặc thành viên khác để nhắc việc.
`;

  showPromptDialog_('AI Prompt - Reminders Today', prompt);
}
```

#### 4.5.5. Optimize System

```javascript
function showOptimizePrompt() {
  const csv = getSelectedCsv_();
  const prompt = `Bạn là chuyên gia tối ưu hóa hệ thống công việc.

Dữ liệu task ở dạng CSV như dưới đây:
${csv}

Hãy:
1) Nhận diện các Category xuất hiện nhiều nhất và kiểu công việc thường xuyên lặp lại.
2) Gợi ý những checklist hoặc quy trình chuẩn tôi nên xây dựng cho các Category đó.
3) Nhận diện các task hay bị Blocked hoặc có Weight cao nhưng liên tục bị dời DueDate, và gợi ý giải pháp tổ chức (ủy quyền, cắt bỏ, chia nhỏ...).
4) Đề xuất cách cải tiến cấu trúc bảng (thêm/bớt cột) nếu cần để giúp bạn hỗ trợ tôi tốt hơn trong tương lai.
`;

  showPromptDialog_('AI Prompt - Optimize System', prompt);
}
```

---

## 5. Gợi Ý Nút Bấm Trong Sheet

Nếu bạn muốn có **nút bấm trực quan** thay vì chỉ dùng menu:

1. Trên Google Sheet, vào **Insert → Drawing** (hoặc Insert → Image → Image in cell/over cells).
2. Vẽ 1 nút đơn giản, ví dụ: chữ "AI Summary".
3. Nhấn chuột phải lên hình → **Assign script…**.
4. Gõ tên hàm Apps Script tương ứng, ví dụ: `showSummaryPrompt`.
5. Lặp lại cho các nút khác:
   - `showPlanningPrompt`
   - `showOverduePrompt`
   - `showReminderPrompt`
   - `showOptimizePrompt`

Khi bấm nút, dialog sẽ hiện prompt + dữ liệu CSV vùng đang chọn.

---

## 6. Best Practices Quản Lý Công Việc

### 6.1. Thiết kế task

- **Rõ ràng & hành động được**:
  - Title nên bắt đầu bằng động từ: `Thiết kế…`, `Viết…`, `Review…`.
  - Description nêu *mục tiêu* + *đầu ra mong đợi*.
- **Kích thước hợp lý**:
  - EstHours nên trong khoảng **0.5–4 giờ** cho task tác nghiệp.
  - Nếu > 4 giờ → cân nhắc **chia nhỏ** thành nhiều task.
- **Một task = một kết quả rõ ràng**.

### 6.2. Dùng Priority & Weight đúng cách

- Priority tập trung vào **tính chất chiến lược & khẩn cấp**:
  - High = quan trọng cho mục tiêu chính hoặc deadline gần.
  - Medium = quan trọng nhưng có thể dời ngắn hạn.
  - Low = nice-to-have.
- Weight dùng để **so sánh trong cùng Priority**:
  - Ví dụ 3 việc Priority = High, nhưng Weight lần lượt 10, 8, 6 → thứ tự xử lý: 10 → 8 → 6.
- Không nên cho quá nhiều task Weight ≥ 8 – nếu > 30% task là "rất quan trọng" thì hệ thống mất ý nghĩa.

### 6.3. Daily Routine (Thói quen hằng ngày)

- **Buổi sáng (5–10 phút)**:
  - Xem lại các task `InProgress` và `Todo` trong 1–3 ngày tới.
  - Điều chỉnh `Weight` nếu ưu tiên thay đổi.
  - Chạy prompt **Summary & Focus** hoặc **Plan Next 3 Days** để có kế hoạch.
- **Trong ngày**:
  - Giữ số lượng task `InProgress` thấp (1–3 task). → Đây là **WIP limit**.
  - Khi chuyển task sang `Done`, cập nhật nhanh `ActualHours` (nếu dùng).
- **Cuối ngày (5 phút)**:
  - Đánh dấu xong việc, update `Status`, `LastUpdated`.
  - Note ngắn vào `AI_Notes` (hoặc dùng AI gợi ý tổng hợp cuối ngày).

### 6.4. Weekly Review

- Mỗi tuần 1 lần (30–45 phút):
  - Lọc các task chưa Done, sắp xếp theo `Project`, `Priority`, `Weight`.
  - Đóng/Archive các task không còn ý nghĩa.
  - Điều chỉnh `DueDate` thực tế.
  - Nhận diện Category lặp lại để tạo **checklist chuẩn**.
  - Chạy prompt **Optimize System** để nhận gợi ý cải tiến.

### 6.5. Quản lý năng lượng thay vì chỉ thời gian

- Phân loại task theo độ nặng về **tư duy** vs **hành chính**:
  - Sử dụng `Category` hoặc `Tags` (`DeepWork`, `ShallowWork`).
- Buổi sáng (não tỉnh táo) → làm việc **Weight cao, cần tập trung**.
- Buổi chiều → việc nhẹ: email, hành chính, cập nhật sheet.

### 6.6. Kết hợp với AI một cách an toàn

- Không gửi dữ liệu nhạy cảm (tên thật, số hợp đồng…) nếu dùng AI public.
- Có thể:
  - Dùng `TaskID` + mô tả trừu tượng.
  - Ẩn bớt các cột nhạy cảm trước khi copy.
- Luôn đọc lại đề xuất của AI, **không thực thi mù quáng**.

---

## 7. Flow Đề Xuất Khi Làm Việc Hằng Ngày

1. Cập nhật task mới vào sheet (điền đầy đủ `Priority`, `Weight`, `DueDate`, `EstHours`).
2. Buổi sáng: chọn toàn bộ danh sách task active → dùng menu **AI Assistant → Plan Next 3 Days**.
3. Thực hiện theo kế hoạch; trong ngày nếu có thay đổi lớn, có thể chạy lại prompt.
4. Cuối ngày: chọn các task `Todo/InProgress` + `Done` trong ngày → dùng prompt **Summary & Focus** để tóm tắt.
5. Cuối tuần: chọn toàn bộ bảng → dùng **Overdue & Risks** và **Optimize System** để dọn dẹp.

---

*File này đi kèm 405 như một hướng dẫn kỹ thuật (Apps Script + best practices) để triển khai hệ thống quản lý công việc cá nhân + AI trên Google Sheet.*
