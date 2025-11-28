# 202. Thiết kế Data & KPI Backbone

## 1. Mục tiêu

- Xác định **nguồn dữ liệu**, **mô hình dữ liệu** và **KPI backbone** phục vụ ra quyết định cho chuỗi.
- Là lớp trung gian giữa hệ thống hiện tại (POS, kế toán, Excel) và các module Mini ERP.

## 2. Nguồn dữ liệu (Data Sources)

- POS (KiotViet):
  - Bán hàng theo đơn, theo SKU, theo cửa hàng.
- Phần mềm kế toán:
  - Doanh thu, chi phí, công nợ, dòng tiền.
- File Excel/Google Sheet:
  - CTKM, kế hoạch bán hàng, kế hoạch nhập hàng.

_(Chi tiết bảng, sơ đồ sẽ bổ sung sau.)_

## 3. Mô hình dữ liệu logic (Logical Data Model)

- **Fact tables (bảng sự kiện)**:
  - Fact_Sales (đơn hàng, dòng đơn)
  - Fact_Inventory (snapshot tồn kho)
  - Fact_Purchase (mua hàng)
  - Fact_Promo (áp dụng CTKM)

- **Dimension tables (bảng chiều)**:
  - Dim_Date
  - Dim_Store
  - Dim_Product (SKU)
  - Dim_Customer

## 4. Bộ KPI backbone

- Doanh thu, lãi gộp, GM% theo shop, theo ngày/tháng.
- Tồn kho, vòng quay tồn, stock-out, tồn chậm/chết.
- Lệch tồn, lệch quỹ/COD.
- Chỉ số giao vận (OTD, First Attempt, tỷ lệ fail).

_(Sẽ liên kết chặt với KPI trong các file 017.1.*)_

## 5. Công nghệ & công cụ dữ liệu

- DB: Postgres / BigQuery (draf).
- ETL: Python (pandas), Airflow/Prefect/lịch chạy đơn giản.
- BI: Metabase / Power BI / Looker Studio.

## 6. Lộ trình triển khai từng bước

- Giai đoạn 1: tập trung Fact_Sales, Dim_Date, Dim_Store, Dim_Product, vài KPI core.
- Giai đoạn 2: thêm tồn kho, mua hàng, promo.
- Giai đoạn 3: tối ưu & thêm module AI (dự báo, đề xuất).
