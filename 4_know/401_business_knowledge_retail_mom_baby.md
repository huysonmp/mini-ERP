# 401. Kiến thức ngành bán lẻ mẹ & bé

## 1. Mục tiêu tài liệu

- Ghi lại **tri thức nền tảng** cho vận hành chuỗi mẹ & bé:
  - Khách hàng, hành vi mua.
  - Đặc thù SKU, danh mục hàng.
  - Các luồng nghiệp vụ chính (O2C, P2P, tồn kho, last-mile, dịch vụ khách).
- Là **input tư duy** cho tài liệu yêu cầu (`1_urs/`) và thiết kế hệ thống (`2_design/`).

## 2. Đặc thù khách hàng mẹ & bé

- Đối tượng: mẹ mang thai, mẹ có con nhỏ, gia đình trẻ.
- Độ nhạy cảm cao với:
  - **An toàn, chất lượng, nguồn gốc** sản phẩm.
  - Độ tin cậy của thương hiệu & nhân viên tư vấn.
- Hành vi mua:
  - Nhiều **mua lặp lại** (sữa, tã, bỉm, khăn, giấy ướt...).
  - Một số là **mua một lần/giai đoạn** (xe đẩy, nôi, cũi...).

_(Sẽ tiếp tục bổ sung theo kinh nghiệm thực tế.)_

## 3. Cấu trúc danh mục và SKU

- Phân nhóm theo:
  - Công dụng (ăn uống, vệ sinh, thời trang, đồ dùng, đồ chơi...).
  - Độ tuổi bé.
  - Độ quan trọng với doanh thu/lợi nhuận.
- Đặc thù:
  - Nhiều SKU nhưng doanh thu tập trung ở nhóm nhỏ (quy tắc 80/20).
  - Hạn dùng (date) & rủi ro tồn chậm/chết cao.

## 4. Các luồng nghiệp vụ chính

- Order-to-Cash (O2C) tại cửa hàng.
- Procure-to-Pay (P2P) & replenishment.
- Quản lý tồn kho & kho trung tâm.
- Last-mile & COD.
- Kế toán & báo cáo quản trị.

## 5. Liên kết với tài liệu khác

- `1_urs/014_erp_core_knowledge.md`
- `1_urs/017_retail_org_governance.md`
- `1_urs/015_promotion_programs.md`
