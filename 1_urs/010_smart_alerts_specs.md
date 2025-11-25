# 010 - Smart Alerts Specifications

## 1. Alert Types

### 1.1 Inventory Alerts
- **Low Stock:** Quantity < reorder_point
- **Out of Stock:** Quantity = 0
- **Dead Stock:** No sales in 60 days
- **Excess Stock:** Quantity > 3× average monthly sales

### 1.2 Sales Alerts
- **Revenue Drop:** Daily revenue < 70% of 7-day average
- **Large Order:** Order value > 5M VND
- **Unusual Discount:** Discount > 30%

### 1.3 Customer Alerts
- **VIP Customer at Risk:** RFM score dropped from 5XX to 3XX
- **High Churn Risk:** No purchase in 90 days (for frequent buyers)

### 1.4 Operational Alerts
- **Order Backlog:** Unfulfilled orders > 50
- **Supplier Delay:** PO overdue > 7 days

## 2. Alert Configuration

```python
ALERT_RULES = {
    'low_stock': {
        'condition': 'quantity < reorder_point',
        'severity': 'warning',
        'frequency': 'daily',
        'enabled': True
    },
    'revenue_drop': {
        'condition': 'daily_revenue < avg_7day * 0.7',
        'severity': 'critical',
        'frequency': 'realtime',
        'enabled': True
    }
}
```

## 3. Zalo Integration

### Setup:
1. Create Zalo OA (Official Account)
2. Get access token
3. Create group for alerts
4. Configure webhook

### Send Alert:
```python
import requests

def send_zalo_alert(message):
    url = "https://openapi.zalo.me/v2.0/oa/message"
    headers = {
        "access_token": ZALO_ACCESS_TOKEN
    }
    data = {
        "recipient": {
            "user_id": ZALO_GROUP_ID
        },
        "message": {
            "text": message
        }
    }
    response = requests.post(url, headers=headers, json=data)
    return response.json()
```

### Alert Message Format:
```
⚠️ CẢNH BÁO: Tồn kho thấp

23 sản phẩm dưới mức an toàn:
• Sữa Enfamil 900g: 8 hộp (CN01)
• Tã Pampers S88: 12 gói (CN02)
...

🔗 Xem chi tiết: http://localhost:3000/inventory
```

## 4. Alert Dashboard

```
┌─────────────────────────────────────────────────────────────┐
│  ⚠️ Cảnh báo Hoạt động                                      │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  🔴 Critical (2)                                            │
│  • Doanh thu hôm nay giảm 25% so với trung bình            │
│  • Chi nhánh Q3: 15 đơn hàng chưa xử lý                     │
│                                                              │
│  🟡 Warning (5)                                             │
│  • 23 SKU dưới mức tồn kho an toàn                          │
│  • 5 sản phẩm không bán được trong 30 ngày                  │
│  • Nhà cung cấp ABC giao hàng trễ 3 ngày                    │
│                                                              │
│  🟢 Info (3)                                                │
│  • Đã nhập 150 sản phẩm mới hôm nay                         │
│  • 12 khách hàng mới đăng ký                                │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

## 5. Alert History

Store all alerts in database for tracking:
```sql
CREATE TABLE alerts_log (
    id SERIAL PRIMARY KEY,
    alert_type VARCHAR(50),
    severity VARCHAR(20),
    message TEXT,
    data JSONB,
    is_resolved BOOLEAN DEFAULT false,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP
);
```

---

**Document Owner:** COO  
**Created by:** Cascade AI  
**Date:** 24/11/2025
