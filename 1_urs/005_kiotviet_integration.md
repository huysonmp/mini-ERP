# 005 - KiotViet API Integration (Phase 2)

## 1. Overview

Tích hợp KiotViet API để tự động đồng bộ dữ liệu mỗi 4 giờ.

## 2. KiotViet API Endpoints

### Authentication
```
POST https://public.kiotapi.com/oauth2/token
Body: {
  "client_id": "...",
  "client_secret": "...",
  "grant_type": "client_credentials"
}
```

### Get Products
```
GET https://public.kiotapi.com/products
Headers: {
  "Retailer": "...",
  "Authorization": "Bearer ..."
}
```

### Get Invoices
```
GET https://public.kiotapi.com/invoices
?lastModifiedFrom=2024-01-01
&currentItem=0
&pageSize=100
```

### Get Customers
```
GET https://public.kiotapi.com/customers
```

## 3. Sync Strategy

- **Frequency:** Every 4 hours
- **Method:** Incremental sync (only changed records)
- **Scheduler:** APScheduler

```python
from apscheduler.schedulers.asyncio import AsyncIOScheduler

scheduler = AsyncIOScheduler()

@scheduler.scheduled_job('interval', hours=4)
async def sync_kiotviet():
    await sync_products()
    await sync_customers()
    await sync_invoices()
    await sync_inventory()
```

## 4. Error Handling

- Retry logic (3 attempts)
- Log all sync activities
- Alert on repeated failures

---

**Document Owner:** COO  
**Created by:** Cascade AI  
**Date:** 24/11/2025
