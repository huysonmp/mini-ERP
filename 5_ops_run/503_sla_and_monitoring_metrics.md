# 503. SLA & chỉ số giám sát vận hành hệ thống
 
## 1. Mục tiêu
 
- Xác định các **chỉ số vận hành hệ thống** (system KPIs) & SLA cơ bản.
 
## 2. Các SLA chính
 
Bảng dưới đây là gợi ý SLA v1 (có thể điều chỉnh theo thực tế):
 
| Mã SLA | Nội dung | Mức cam kết (v1) | Ghi chú |
|--------|----------|------------------|--------|
| SLA-ETL-01 | Dữ liệu bán hàng & tồn kho ngày hôm trước sẵn sàng | Trước **07:30** sáng hôm sau, ≥ 95% ngày trong tháng | Phục vụ họp sáng COO/Head |
| SLA-API-01 | Uptime Mini ERP backend & dashboard | ≥ **99%** thời gian/tháng (giờ làm việc) | Không tính thời gian bảo trì đã thông báo |
| SLA-INC-RESP-L2 | Thời gian **phản hồi** sự cố L2 | ≤ **60 phút** trong giờ làm việc | Từ lúc báo đến lúc người phụ trách xác nhận "đã nhận" |
| SLA-INC-RESP-L3 | Thời gian **phản hồi** sự cố L3 | ≤ **30 phút**, kể cả ngoài giờ (nếu on-call) | Khi hệ thống ngừng hoạt động hoặc số liệu sai nghiêm trọng |
| SLA-INC-RES-L2 | Thời gian **khắc phục tạm** L2 | ≤ **4 giờ** | Có thể dùng giải pháp tạm để user tiếp tục làm việc |
| SLA-INC-RES-L3 | Thời gian **khắc phục tạm** L3 | ≤ **2 giờ** | Ví dụ rollback, tạm dùng báo cáo offline |
 
(Có thể bổ sung SLA cho độ trễ dashboard, thời gian xử lý batch lớn… nếu cần.)
 
## 3. Chỉ số giám sát (Monitoring Metrics)
 
Một số chỉ số nên theo dõi định kỳ:
 
- **ETL Success Rate**: % số lần job ETL chạy thành công / tổng số lần chạy.
- **Data Freshness**: % ngày mà dữ liệu hôm trước sẵn sàng trước 07:30.
- **System Uptime**: % thời gian hệ thống (API + dashboard) hoạt động.
- **Incident Volume by Severity**: số lượng incident L1/L2/L3 theo tuần/tháng.
- **Mean Time to Acknowledge (MTTA)**: thời gian trung bình từ khi báo sự cố đến khi được nhận.
- **Mean Time to Recover (MTTR)**: thời gian trung bình từ khi sự cố bắt đầu đến khi khắc phục tạm.
 
## 4. Cách theo dõi & báo cáo
 
- **Job ETL & Data Freshness**:
  - Lưu log job (bắt đầu/kết thúc, status, thời gian chạy) vào bảng log riêng.
  - Tạo dashboard nhỏ cho Data/IT để xem lịch sử ETL.
- **Uptime & lỗi hệ thống**:
  - Sử dụng tool đơn giản (health check HTTP, ping) hoặc dịch vụ monitor bên ngoài.
  - Log lỗi API vào file/bảng log, đếm số lỗi theo loại.
- **Incident metrics**:
  - Mọi incident phải ghi vào bảng/tệp log (xem `010_smart_alerts_specs.md` và `502_incident_and_support_process.md`).
  - Tính toán MTTA, MTTR từ các trường thời gian.
 
## 5. Liên kết với vai trò & quy trình
 
- COO & Head Ops: quan tâm Data Freshness, Uptime, số lượng incident L2/L3.
- Finance Lead: quan tâm việc hệ thống sẵn sàng cho đối soát số liệu kế toán.
- Data/IT: chịu trách nhiệm chính với SLA ETL, uptime, xử lý sự cố kỹ thuật.
