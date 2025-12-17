# 017. SIPOC tổng – Toàn công ty (end-to-end)

## 1. Mục đích

- Tạo một bức tranh **end-to-end** về cách công ty tạo ra giá trị: từ thu hút nhu cầu → bán → giao hàng → thu tiền/COD → hậu mãi → dữ liệu báo cáo.
- Giúp nhìn nhanh:
  - Điểm giao giữa các bộ phận (handoff).
  - Những nơi dễ phát sinh lỗi (thông tin, CTKM, tồn kho, COD, đổi trả).
  - Các output quan trọng để quản trị bằng số.

---

## 2. Bản đồ SIPOC tổng theo luồng chính

### 2.1. Luồng A – Marketing/Content → Tạo nhu cầu (Demand generation)

| Luồng (Process) | S (Suppliers) | I (Inputs) | P (Process) | O (Outputs) | C (Customers) |
|---|---|---|---|---|---|
| Thu hút nhu cầu & nhận tương tác | CEO, MKT, SAL | Danh mục SKU trọng tâm, thông điệp, ngân sách, lịch CTKM | Lập kế hoạch → sản xuất nội dung → đăng tải → đo lường tương tác | Lượt tiếp cận/tương tác; inbox/comment; nhu cầu mua phát sinh | Khách hàng, Online page, SAL |

**Điểm kiểm soát quan trọng**

- Nội dung & CTKM phải có **1 nguồn “truth”** (giá/điều kiện/ thời gian).

---

### 2.2. Luồng B – Bán hàng Offline (In-store O2C)

| Luồng (Process) | S (Suppliers) | I (Inputs) | P (Process) | O (Outputs) | C (Customers) |
|---|---|---|---|---|---|
| Bán hàng tại cửa hàng | Khách hàng, MKT, SAL, SCM | Nhu cầu khách, tồn kệ, CTKM/giá, SOP bán hàng | Đón tiếp → tư vấn → chốt đơn → thu tiền → giao hàng tại quầy | Bill offline; trải nghiệm dịch vụ; dữ liệu bán hàng | Khách hàng, SM/CHT, SAL |

**Điểm kiểm soát quan trọng**

- Giá/CTKM tại POS phải đúng; thao tác thu ngân phải đúng để tránh lệch quỹ.

---

### 2.3. Luồng C – Bán hàng Online (Online page O2C)

| Luồng (Process) | S (Suppliers) | I (Inputs) | P (Process) | O (Outputs) | C (Customers) |
|---|---|---|---|---|---|
| Chốt đơn online & tạo đơn | Khách hàng, MKT, cửa hàng | Inbox/comment, CTKM, tồn kho shop, policy đổi trả | Tiếp nhận → tư vấn → chốt đơn → tạo đơn hệ thống → chuyển soạn hàng | Đơn online; thông tin giao hàng chuẩn; ghi chú soạn hàng | Khách hàng, cửa hàng (SM/SS) |

**Điểm kiểm soát quan trọng**

- Sai thông tin đơn (địa chỉ/CTKM/SKU) là nguồn lỗi lớn → cần checklist tạo đơn.

---

### 2.4. Luồng D – Soạn hàng/Đóng gói/Điều phối giao hàng

| Luồng (Process) | S (Suppliers) | I (Inputs) | P (Process) | O (Outputs) | C (Customers) |
|---|---|---|---|---|---|
| Soạn hàng & bàn giao giao vận | Online page, SM/CHT, SS, SHP | Đơn đã tạo, tồn kho, tiêu chuẩn đóng gói | Soạn hàng → kiểm SKU → đóng gói → bàn giao shipper → cập nhật trạng thái | Đơn đã bàn giao; trạng thái giao; chứng từ giao hàng | Khách hàng, SM/CHT, FIN/ACC |

**Điểm kiểm soát quan trọng**

- Sai SKU/thiếu hàng → tăng đổi trả/khiếu nại.

---

### 2.5. Luồng E – COD/Đối soát tiền & kế toán

| Luồng (Process) | S (Suppliers) | I (Inputs) | P (Process) | O (Outputs) | C (Customers) |
|---|---|---|---|---|---|
| Thu COD & đối soát | SHP, SM/CHT, FIN/ACC | COD thu được, chứng từ giao hàng, báo cáo cửa hàng | Thu COD → nộp cuối ca/ngày → đối soát cửa hàng-kế toán → ghi nhận sổ sách | Chốt COD; giảm lệch; dữ liệu kế toán | CEO, FIN, SAL, ASL |

**Điểm kiểm soát quan trọng**

- “Chốt COD đúng hạn” + “chứng từ đầy đủ” là điều kiện để số liệu đáng tin.

---

### 2.6. Luồng F – Khiếu nại/Đổi trả (Online + Offline)

| Luồng (Process) | S (Suppliers) | I (Inputs) | P (Process) | O (Outputs) | C (Customers) |
|---|---|---|---|---|---|
| Khiếu nại/đổi trả toàn shop | Khách hàng, SM/CHT, Online page, FIN (khi hoàn tiền) | Case log, chứng cứ, chính sách đổi trả, lịch sử đơn | Tiếp nhận tuyến 1 (shop/online) → phân loại → **SAL quyết định** → thực thi (đổi/hoàn/đền) → RCA | Quyết định xử lý; hoàn tiền/đổi trả; báo cáo nguyên nhân gốc | Khách hàng, CEO, SAL, ASL |

**Điểm kiểm soát quan trọng**

- Case log chuẩn hóa (mã đơn, nguyên nhân, mức độ, hướng xử lý) để giảm tranh cãi và cải tiến quy trình.

---

### 2.7. Luồng G – Nhận hàng tại cửa hàng (Store receiving) & tồn kho shop

| Luồng (Process) | S (Suppliers) | I (Inputs) | P (Process) | O (Outputs) | C (Customers) |
|---|---|---|---|---|---|
| Nhận hàng tại cửa hàng & đảm bảo tồn đúng | SCM/WS, đơn vị vận chuyển, SM/SS | Phiếu giao/điều chuyển, quy định kiểm date/tem nhãn | Nhận → kiểm đếm → kiểm date/tem → ghi nhận → báo lệch → sắp xếp | Biên bản nhận hàng; tồn kho shop đúng hơn; hạn chế thiếu/hỏng | Khách hàng, SAL, SCM |

**Điểm kiểm soát quan trọng**

- Nhận hàng là “điểm vào tồn kho shop” → nếu không chuẩn sẽ kéo theo sai bán hàng, sai CTKM, sai kiểm kê.

---

### 2.8. Luồng H – Báo cáo (EOD/tuần/tháng) & quản trị cải tiến

| Luồng (Process) | S (Suppliers) | I (Inputs) | P (Process) | O (Outputs) | C (Customers) |
|---|---|---|---|---|---|
| Báo cáo & cải tiến | SS/Online page/SHP → SM/CHT → SAL; dữ liệu hệ thống; ASL | Báo cáo EOD, KPI, sự cố, tồn kho key, khiếu nại | Tổng hợp EOD → review KPI → họp tuần → chốt hành động cải tiến | Báo cáo chuẩn; action list; cập nhật SOP/hệ thống | CEO, ASL, các Lead |

**Điểm kiểm soát quan trọng**

- EOD phải chốt đúng “3 số”: doanh thu, quỹ tiền mặt, COD + danh sách sự cố.

---

## 3. Ranh giới trách nhiệm (tóm tắt theo quyết định hiện tại)

- **Online Page Staff:** R chốt đơn online, tạo đơn, tuyến 1 CSKH/when needed escalate.
- **Sales Staff (Shop):** R bán hàng tại quầy; R nhận hàng tại cửa hàng theo phân công; R tuyến 1 đổi trả tại shop.
- **Store Manager (CHT/CHP):** A vận hành shop; A tiền mặt/COD tại shop; tổng hợp EOD và nộp SAL.
- **SAL (Phượng):** **A khiếu nại/đổi trả toàn shop** (online + offline); điều hành hiệu suất chuỗi.
- **MKT:** R thiết kế và **thiết lập CTKM trên hệ thống**; triển khai nội dung/POSM.

---

## 4. Danh sách điểm nghẽn/rủi ro nên ưu tiên nhìn trên SIPOC

- **Sai CTKM/giá (setup hệ thống ↔ truyền thông ↔ POS):** cần checklist test CTKM.
- **Sai thông tin đơn online:** cần checklist tạo đơn + quy định bắt buộc (địa chỉ, SĐT, phương thức thanh toán).
- **Nhận hàng tại cửa hàng:** cần biên bản nhận hàng chuẩn + quy định xử lý lệch.
- **COD & chốt quỹ:** cần quy trình chốt số cuối ngày & đối soát.
- **Case đổi trả/khiếu nại:** cần case log chuẩn + SLA xử lý + tiêu chí escalate SAL.
