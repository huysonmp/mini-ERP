# 603. Đo lường mức độ sử dụng & khảo sát người dùng
 
## 1. Mục tiêu
 
- Đo xem hệ thống & quy trình mới **được dùng đến đâu**, người dùng cảm nhận thế nào.
 
## 2. Chỉ số adoption (gợi ý v1)
 
| Chỉ số | Định nghĩa | Đối tượng | Tần suất |
|--------|-----------|-----------|----------|
| Active Users/Week | Số user đăng nhập ít nhất 1 lần/tuần / tổng user được cấp quyền | Theo vai trò (CHT, NVBH, kho, kế toán) | Hàng tuần |
| Module Usage Rate | % user trong nhóm có sử dụng module chính (O2C, Inventory, P2P, Last-mile, Finance Lite) | CHT, NVBH, kho, kế toán | Hàng tuần/tháng |
| Data Trust Score | % câu trả lời "Tôi tin tưởng số liệu trên dashboard" ở mức 4–5/5 | CEO/COO, Lead, CHT | Hàng quý (qua survey) |
| Training Completion Rate | % user đã tham gia đào tạo & hoàn thành quiz | Tất cả vai trò bắt buộc | Theo phase triển khai |
 
## 3. Khảo sát định kỳ (survey nội bộ)
 
Gợi ý **form khảo sát ngắn 5–7 câu**, theo thang điểm 1–5:
 
1. "Tôi thấy hệ thống Mini ERP/dashboards **dễ sử dụng**" (1 = Rất khó, 5 = Rất dễ).
2. "Hệ thống giúp tôi **làm việc hiệu quả hơn** so với trước" (1 = Không, 5 = Rất nhiều).
3. "Tôi **tin tưởng số liệu** trên dashboard & báo cáo" (1 = Không tin, 5 = Rất tin).
4. "Tôi hiểu rõ **KPI của mình** và cách hệ thống đo lường" (1 = Không hiểu, 5 = Rất rõ).
5. "Nếu hệ thống này bị tắt 1 ngày, công việc của tôi sẽ bị ảnh hưởng" (1 = Ít, 5 = Rất nhiều).
6. Câu hỏi mở: "Điều gì anh/chị **thích nhất** ở hệ thống mới?".
7. Câu hỏi mở: "Điều gì anh/chị muốn **cải thiện nhất** trong hệ thống/quy trình?".
 
Có thể thu thập survey sau:
 
- Kết thúc mỗi phase (sau pilot).  
- 3–6 tháng sau khi rollout rộng để đánh giá lại adoption.
