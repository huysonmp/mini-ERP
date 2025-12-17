# Chương trình khách hàng thân thiết (Loyalty & Membership)

## 1. Mục tiêu
- Tăng tần suất mua lại của khách hàng.
- Tăng giá trị vòng đời khách hàng (LTV).
- Xây dựng cộng đồng khách hàng trung thành, dễ kích hoạt khi có chiến dịch mới.

## 2. Điều kiện tham gia
- Khách cung cấp tối thiểu:
  - Họ tên.
  - Số điện thoại.
- Mỗi số điện thoại tương ứng **1 tài khoản thành viên** trên Mini ERP.

## 3. Hạng thành viên (gợi ý cấu trúc)
- **Member (Mặc định):**
  - Được tích điểm cho mỗi đơn hàng.
- **Silver:**
  - Tổng chi tiêu ≥ X trong 12 tháng gần nhất.
- **Gold:**
  - Tổng chi tiêu ≥ Y trong 12 tháng gần nhất.
- **Platinum:**
  - Tổng chi tiêu ≥ Z trong 12 tháng gần nhất.

> X/Y/Z sẽ được điều chỉnh theo thực tế doanh thu và chiến lược từng giai đoạn.

## 4. Cách tích điểm
- Mặc định: **1 điểm cho mỗi 10.000đ doanh thu** (có thể thay đổi tùy chính sách).
- Điểm chỉ được cộng khi đơn ở trạng thái **"Hoàn tất"**.
- Một số mặt hàng đặc biệt có thể **không tích điểm** (ví dụ: hàng xả kho mạnh, hàng có biên lợi nhuận thấp...).

## 5. Quy đổi điểm
- Gợi ý: **1 điểm = 100đ** khi dùng để thanh toán.
- Điểm có thể sử dụng để:
  - Trừ trực tiếp trên hóa đơn.
  - Đổi quà / voucher theo catalog (nếu có triển khai).
- Có thể đặt **giá trị tối thiểu** để được dùng điểm (ví dụ: tối thiểu 50 điểm mới được dùng).

## 6. Quyền lợi theo hạng (ví dụ)
- **Member:**
  - Tích điểm theo mặc định.
  - Nhận thông tin khuyến mãi sớm.
- **Silver:**
  - +x% điểm thưởng so với Member.
  - Ưu đãi sinh nhật (mã giảm giá / quà tặng).
- **Gold:**
  - +y% điểm thưởng.
  - Ưu tiên tham gia các đợt sale đặc biệt / pre-order.
- **Platinum:**
  - +z% điểm thưởng.
  - Chăm sóc riêng (CSKH 1-1, ưu đãi VIP, quà tri ân định kỳ).

> Các giá trị x/y/z sẽ được chốt theo chiến lược thực tế.

## 7. Quy tắc vận hành trên Mini ERP
- Khi lập hóa đơn **luôn chọn đúng khách hàng** để ghi nhận điểm và lịch sử mua.
- Không dùng số điện thoại nội bộ (nhân viên, quản lý) để "tích điểm hộ" khách.
- Định kỳ (tháng / quý):
  - Chạy báo cáo doanh số theo khách hàng.
  - Cập nhật hạng thành viên (tự động hoặc bán tự động tùy khả năng của hệ thống).
- Với các chiến dịch dành riêng cho từng hạng:
  - Lọc danh sách khách theo hạng trên Mini ERP.
  - Xuất / đồng bộ sang kênh gửi tin (Zalo, SMS, email...) nếu cần.
