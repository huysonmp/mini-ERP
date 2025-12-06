# 1001. Giả thuyết giá trị (Value Hypotheses)

## 1. Mục tiêu

- Liệt kê các **giả thuyết giá trị** của từng hạng mục giải pháp.

## 2. Cấu trúc gợi ý

- "Nếu triển khai [giải pháp X], thì [KPI Y] sẽ cải thiện từ [mức A] lên [mức B] trong [thời gian T]."

## 3. Các giả thuyết giá trị v1

1. **Data & KPI backbone + COO dashboard**  
    - Nếu triển khai **Data & KPI backbone** (Fact_Sales + Dim_Date/Store/Product + 5–7 KPI xương sống) và **COO dashboard**,  
      thì **thời gian chuẩn bị báo cáo cho CEO/COO** sẽ giảm từ ~2–3 ngày/tháng xuống còn **< 0.5 ngày/tháng** trong vòng **3 tháng**.  
    - Đồng thởi, **tỷ lệ quyết định dựa trên dữ liệu (data-driven)** trong các cuộc họp tuần sẽ tăng từ cảm tính lên **> 80% KPI có số liệu rõ**.

2. **Module O2C @ Store + kiểm soát tồn & quỹ**  
    - Nếu chuẩn hóa luồng **O2C tại cửa hàng** (bán/đổi/trả + đóng ca + lệch quỹ) và kết nối với Data/KPI,  
      thì **tần suất lệch quỹ đáng kể (>500k/ca)** sẽ giảm từ mức ước tính hiện tại (X lần/tháng) xuống còn **≤ 1 lần/tháng** trong vòng **6 tháng**.  
    - AOV và tỷ lệ bán chéo cũng được kỳ vọng tăng **5–10%** nhờ nhìn rõ top SKU & hành vi khách.

3. **Inventory & Warehouse + kiểm kê chuẩn**  
    - Nếu triển khai module **Inventory & Warehouse** với quy trình kiểm kê chuẩn & cảnh báo tồn chậm/chết,  
      thì **Inventory accuracy** tại các shop pilot sẽ tăng từ ~90% lên **≥ 97%**,  
      và **giá trị tồn chậm/chết** (theo định nghĩa trong 4_know/403) giảm **10–20%** sau **9–12 tháng**.

4. **P2P & Replenishment dựa trên KPI**  
    - Nếu triển khai module **P2P & Replenishment** dựa trên nhu cầu thực & KPI tồn kho,  
      thì **vòng quay tồn kho** cho nhóm SKU chính sẽ tăng từ ~X lên **X+2 vòng/năm** (ví dụ: từ 6 lên 8),  
      đồng thởi **DIO** giảm **5–10 ngày** sau **12 tháng**.

5. **Last-mile & COD tracking**  
    - Nếu tracking đầy đủ **Last-mile & COD** (trạng thái giao, thu COD, nộp COD, lệch COD),  
      thì **lệch COD** trung bình/tháng sẽ giảm ít nhất **50%** sau **6 tháng**,  
      và **tỷ lệ nộp COD đúng hạn** tăng lên **≥ 95%**.

6. **Finance Lite & báo cáo quản trị**  
    - Nếu triển khai **Finance Lite** để nối dữ liệu bán hàng–tồn–kế toán,  
      thì **thời gian chuẩn bị P&L quản trị** sẽ giảm từ **5–7 ngày** sau cuối tháng xuống **< 2 ngày**,  
      và **số lần phải chỉnh sửa báo cáo do sai/lệch số liệu** giảm ít nhất **50%** sau **6–9 tháng**.

7. **Enablement & đào tạo theo vai trò**  
    - Nếu thực hiện chương trình **đào tạo theo vai trò** (601) và theo dõi adoption (603),  
      thì **tỷ lệ user active/tuần** ở nhóm CHT/NVBH/kho/kế toán sẽ đạt **≥ 80%** trong vòng **3 tháng** sau rollout cho từng nhóm cửa hàng.
