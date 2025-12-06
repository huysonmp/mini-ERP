# 002 - Technical Architecture: OIDD_Rec1

## 1. System Overview

### Architecture Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                    User (COO)                                │
│                  Windows 11 PC                               │
└─────────────────────────────────────────────────────────────┘
                          │
                          ↓
┌─────────────────────────────────────────────────────────────┐
│                 Frontend Layer                               │
│              Flutter Web (Dart)                              │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  UI Components                                       │   │
│  │  - Dashboard                                         │   │
│  │  - Analytics Reports                                 │   │
│  │  - Data Upload                                       │   │
│  │  - Export Functions                                  │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                              │
│  State Management: Provider / Riverpod                      │
│  HTTP Client: dio                                            │
│  Charts: fl_chart                                            │
└─────────────────────────────────────────────────────────────┘
                          │
                          ↓ HTTP/REST API
┌─────────────────────────────────────────────────────────────┐
│                 Backend Layer                                │
│              Python FastAPI                                  │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  API Endpoints                                       │   │
│  │  - /api/upload/excel                                 │   │
│  │  - /api/dashboard/kpis                               │   │
│  │  - /api/analytics/rfm                                │   │
│  │  - /api/reports/export                               │   │
│  │  - /api/alerts/configure                             │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                              │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  Business Logic Layer                                │   │
│  │  - ETL Pipeline                                      │   │
│  │  - Analytics Engine (RFM, Cohort, ABC)              │   │
│  │  - KPI Calculator                                    │   │
│  │  - Alert Engine                                      │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                              │
│  ORM: SQLAlchemy                                             │
│  Validation: Pydantic                                        │
│  Background Jobs: APScheduler                                │
└─────────────────────────────────────────────────────────────┘
                          │
                          ↓ SQL
┌─────────────────────────────────────────────────────────────┐
│                 Data Layer                                   │
│              PostgreSQL 15+                                  │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  Core Tables                                         │   │
│  │  - products, customers, orders                       │   │
│  │  - order_items, inventory, branches                  │   │
│  │  - employees, suppliers, purchase_orders             │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                              │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  Analytics Tables                                    │   │
│  │  - rfm_segments, cohort_analysis                     │   │
│  │  - abc_classification, product_affinity              │   │
│  │  - kpi_snapshots, alerts_log                         │   │
│  └─────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
                          │
                          ↓
┌─────────────────────────────────────────────────────────────┐
│                 External Integrations                        │
│  ┌──────────────────┐  ┌──────────────────┐                │
│  │  Zalo API        │  │  KiotViet API    │                │
│  │  (Alerts)        │  │  (Phase 2)       │                │
│  └──────────────────┘  └──────────────────┘                │
└─────────────────────────────────────────────────────────────┘
```

---

## 2. Technology Stack

### Frontend: Flutter Web

**Version:** Flutter 3.16+ (Stable)

**Core Packages:**
```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # State Management
  provider: ^6.1.1
  riverpod: ^2.4.9
  
  # HTTP & API
  dio: ^5.4.0
  http: ^1.1.2
  
  # Data Visualization
  fl_chart: ^0.66.0
  syncfusion_flutter_charts: ^24.1.41
  
  # File Handling
  file_picker: ^6.1.1
  excel: ^4.0.2
  pdf: ^3.10.7
  
  # UI Components
  flutter_screenutil: ^5.9.0
  google_fonts: ^6.1.0
  
  # Utilities
  intl: ^0.18.1
  logger: ^2.0.2
```

**Why Flutter Web?**
- ✅ Single codebase for web
- ✅ Rich UI components
- ✅ Good performance for dashboards
- ✅ Easy to extend to mobile later
- ✅ Hot reload for fast development

---

### Backend: Python FastAPI

**Version:** Python 3.11+

**Core Packages:**
```python
# requirements.txt
fastapi==0.109.0
uvicorn[standard]==0.27.0
sqlalchemy==2.0.25
psycopg2-binary==2.9.9
pydantic==2.5.3
pydantic-settings==2.1.0

# Data Processing
pandas==2.1.4
numpy==1.26.3
openpyxl==3.1.2

# Analytics
scikit-learn==1.4.0
scipy==1.11.4

# Background Jobs
apscheduler==3.10.4
celery==5.3.4  # Optional for Phase 2

# API & Utilities
python-multipart==0.0.6
python-jose[cryptography]==3.3.0
passlib[bcrypt]==1.7.4
python-dotenv==1.0.0

# Export
reportlab==4.0.8
xlsxwriter==3.1.9

# Zalo Integration
requests==2.31.0

# Testing
pytest==7.4.4
pytest-asyncio==0.23.3
```

**Why FastAPI?**
- ✅ Fast performance (async support)
- ✅ Auto API documentation (Swagger)
- ✅ Type hints with Pydantic
- ✅ Easy to learn for juniors
- ✅ Great for data-heavy operations

---

### Database: PostgreSQL

**Version:** PostgreSQL 15+

**Why PostgreSQL?**
- ✅ Excellent for analytics queries
- ✅ JSON support (flexible schema)
- ✅ Window functions (for cohort analysis)
- ✅ Mature and stable
- ✅ Free and open-source

**Extensions:**
```sql
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm";  -- For text search
CREATE EXTENSION IF NOT EXISTS "btree_gin"; -- For indexing
```

---

## 3. Project Structure

### Frontend Structure (Flutter)

```
oidd_rec1_flutter/
├── lib/
│   ├── main.dart
│   ├── app.dart
│   │
│   ├── core/
│   │   ├── constants/
│   │   │   ├── api_constants.dart
│   │   │   ├── app_colors.dart
│   │   │   └── app_strings.dart
│   │   ├── utils/
│   │   │   ├── date_formatter.dart
│   │   │   ├── number_formatter.dart
│   │   │   └── validators.dart
│   │   └── services/
│   │       ├── api_service.dart
│   │       ├── storage_service.dart
│   │       └── export_service.dart
│   │
│   ├── data/
│   │   ├── models/
│   │   │   ├── kpi_model.dart
│   │   │   ├── product_model.dart
│   │   │   ├── customer_model.dart
│   │   │   └── order_model.dart
│   │   ├── repositories/
│   │   │   ├── dashboard_repository.dart
│   │   │   ├── analytics_repository.dart
│   │   │   └── upload_repository.dart
│   │   └── providers/
│   │       ├── dashboard_provider.dart
│   │       └── analytics_provider.dart
│   │
│   ├── presentation/
│   │   ├── screens/
│   │   │   ├── home/
│   │   │   │   ├── home_screen.dart
│   │   │   │   └── widgets/
│   │   │   ├── dashboard/
│   │   │   │   ├── dashboard_screen.dart
│   │   │   │   └── widgets/
│   │   │   │       ├── kpi_card.dart
│   │   │   │       ├── sales_chart.dart
│   │   │   │       └── branch_comparison.dart
│   │   │   ├── analytics/
│   │   │   │   ├── rfm_screen.dart
│   │   │   │   ├── cohort_screen.dart
│   │   │   │   ├── abc_screen.dart
│   │   │   │   └── affinity_screen.dart
│   │   │   ├── upload/
│   │   │   │   └── upload_screen.dart
│   │   │   └── reports/
│   │   │       └── reports_screen.dart
│   │   │
│   │   └── widgets/
│   │       ├── common/
│   │       │   ├── app_button.dart
│   │       │   ├── app_card.dart
│   │       │   └── loading_indicator.dart
│   │       └── charts/
│   │           ├── line_chart_widget.dart
│   │           ├── bar_chart_widget.dart
│   │           └── pie_chart_widget.dart
│   │
│   └── routes/
│       └── app_routes.dart
│
├── assets/
│   ├── images/
│   └── fonts/
│
├── test/
│   ├── unit/
│   └── widget/
│
├── pubspec.yaml
└── README.md
```

---

### Backend Structure (FastAPI)

```
oidd_rec1_backend/
├── app/
│   ├── main.py
│   ├── config.py
│   │
│   ├── api/
│   │   ├── __init__.py
│   │   ├── deps.py
│   │   └── v1/
│   │       ├── __init__.py
│   │       ├── endpoints/
│   │       │   ├── upload.py
│   │       │   ├── dashboard.py
│   │       │   ├── analytics.py
│   │       │   ├── reports.py
│   │       │   └── alerts.py
│   │       └── router.py
│   │
│   ├── core/
│   │   ├── __init__.py
│   │   ├── config.py
│   │   ├── security.py
│   │   └── logging.py
│   │
│   ├── db/
│   │   ├── __init__.py
│   │   ├── base.py
│   │   ├── session.py
│   │   └── init_db.py
│   │
│   ├── models/
│   │   ├── __init__.py
│   │   ├── product.py
│   │   ├── customer.py
│   │   ├── order.py
│   │   ├── inventory.py
│   │   ├── branch.py
│   │   ├── employee.py
│   │   └── analytics.py
│   │
│   ├── schemas/
│   │   ├── __init__.py
│   │   ├── product.py
│   │   ├── customer.py
│   │   ├── order.py
│   │   ├── kpi.py
│   │   └── analytics.py
│   │
│   ├── services/
│   │   ├── __init__.py
│   │   ├── etl_service.py
│   │   ├── analytics_service.py
│   │   ├── kpi_service.py
│   │   ├── alert_service.py
│   │   └── export_service.py
│   │
│   ├── utils/
│   │   ├── __init__.py
│   │   ├── excel_parser.py
│   │   ├── data_validator.py
│   │   ├── date_utils.py
│   │   └── zalo_client.py
│   │
│   └── analytics/
│       ├── __init__.py
│       ├── rfm.py
│       ├── cohort.py
│       ├── abc.py
│       ├── affinity.py
│       └── forecasting.py  # Phase 2
│
├── alembic/
│   ├── versions/
│   └── env.py
│
├── tests/
│   ├── __init__.py
│   ├── conftest.py
│   ├── test_api/
│   ├── test_services/
│   └── test_analytics/
│
├── scripts/
│   ├── init_db.py
│   ├── seed_data.py
│   └── backup.py
│
├── requirements.txt
├── .env.example
├── alembic.ini
└── README.md
```

---

## 4. Database Schema (High-Level)

### Core Tables

```sql
-- Products
products (
  id, code, name, category_id, 
  unit_price, cost_price, supplier_id,
  created_at, updated_at
)

-- Customers
customers (
  id, code, name, phone, email,
  address, customer_group,
  first_purchase_date, last_purchase_date,
  total_orders, total_spent,
  created_at, updated_at
)

-- Orders
orders (
  id, code, customer_id, branch_id,
  order_date, total_amount, discount,
  status, employee_id,
  created_at, updated_at
)

-- Order Items
order_items (
  id, order_id, product_id,
  quantity, unit_price, discount,
  subtotal
)

-- Inventory
inventory (
  id, product_id, branch_id,
  quantity, reorder_point, reorder_quantity,
  last_updated
)

-- Branches
branches (
  id, code, name, address,
  manager_id, phone,
  created_at, updated_at
)

-- Employees
employees (
  id, code, name, branch_id,
  position, hire_date,
  created_at, updated_at
)
```

### Analytics Tables

```sql
-- RFM Segments
rfm_segments (
  id, customer_id,
  recency_score, frequency_score, monetary_score,
  rfm_segment, segment_name,
  calculated_at
)

-- Cohort Analysis
cohort_analysis (
  id, cohort_month,
  month_number, customers_count,
  retention_rate,
  calculated_at
)

-- ABC Classification
abc_classification (
  id, product_id,
  revenue_contribution, cumulative_percentage,
  abc_class,
  calculated_at
)

-- KPI Snapshots
kpi_snapshots (
  id, date, kpi_name, kpi_value,
  branch_id, category,
  created_at
)
```

---

## 5. API Design

### Base URL
```
http://localhost:8000/api/v1
```

### Key Endpoints

#### Upload APIs
```
POST /upload/excel/products
POST /upload/excel/customers
POST /upload/excel/orders
POST /upload/excel/inventory
POST /upload/excel/branches
POST /upload/excel/employees
POST /upload/excel/purchase-orders

Response: {
  "success": true,
  "records_imported": 1234,
  "errors": [],
  "import_id": "uuid"
}
```

#### Dashboard APIs
```
GET /dashboard/overview
  → Returns: Today's KPIs, trends, alerts

GET /dashboard/kpis?date_from=2024-01-01&date_to=2024-12-31
  → Returns: All KPIs for date range

GET /dashboard/branches
  → Returns: Branch comparison data
```

#### Analytics APIs
```
GET /analytics/rfm
  → Returns: RFM segments with customer counts

GET /analytics/cohort?cohort_type=monthly
  → Returns: Cohort retention matrix

GET /analytics/abc?category=all
  → Returns: ABC classification of products

GET /analytics/affinity?min_support=0.01
  → Returns: Product affinity rules
```

#### Reports APIs
```
POST /reports/export
  Body: {
    "report_type": "rfm",
    "format": "pdf",
    "date_range": {...}
  }
  → Returns: Download link

GET /reports/scheduled
  → Returns: List of scheduled reports
```

#### Alerts APIs
```
GET /alerts/active
  → Returns: Current active alerts

POST /alerts/configure
  Body: {
    "alert_type": "low_stock",
    "threshold": 10,
    "enabled": true
  }
```

---

## 6. Development Environment Setup

### Prerequisites

```bash
# Windows 11 Requirements
- Windows 11 Pro/Home
- RAM: 8GB minimum (16GB recommended)
- Storage: 20GB free space
- Internet connection (for initial setup)
```

### Installation Steps

#### 1. Install PostgreSQL
```bash
# Download from: https://www.postgresql.org/download/windows/
# Version: 15.x or higher
# Default port: 5432
# Remember your postgres password!
```

#### 2. Install Python
```bash
# Download from: https://www.python.org/downloads/
# Version: 3.11 or higher
# ✅ Check "Add Python to PATH"
```

#### 3. Install Flutter
```bash
# Download from: https://docs.flutter.dev/get-started/install/windows
# Extract to: C:\flutter
# Add to PATH: C:\flutter\bin

# Verify installation
flutter doctor
```

#### 4. Install Git
```bash
# Download from: https://git-scm.com/download/win
```

#### 5. Install VS Code (or Windsurf)
```bash
# Already installed ✅
# Extensions needed:
# - Python
# - Flutter
# - PostgreSQL
```

---

## 7. Local Development Workflow

### Backend Setup

```bash
# 1. Go to project root
cd d:\ok\total\cutebaby\Mini ERP

# 2. Create dev folder (once)
mkdir 3_dev
cd 3_dev

# 3. Create backend folder
mkdir backend
cd backend

# 2. Create virtual environment
python -m venv venv
venv\Scripts\activate

# 3. Install dependencies
pip install -r requirements.txt

# 4. Setup .env file
copy .env.example .env
# Edit .env with your PostgreSQL credentials

# 5. Initialize database
python scripts/init_db.py

# 6. Run migrations
alembic upgrade head

# 7. Start server
uvicorn app.main:app --reload --port 8000
```

### Frontend Setup

```bash
# 1. Go to dev folder
cd d:\ok\total\cutebaby\Mini ERP\3_dev

# 2. Create frontend folder
mkdir frontend
cd frontend

flutter create oidd_rec1_flutter
cd oidd_rec1_flutter

# 2. Install dependencies
flutter pub get

# 3. Run web app
flutter run -d chrome --web-port 3000
```

---

## 8. Deployment Configuration

### Backend (FastAPI)

**File: `app/config.py`**
```python
from pydantic_settings import BaseSettings

class Settings(BaseSettings):
    # App
    APP_NAME: str = "OIDD_Rec1"
    APP_VERSION: str = "1.0.0"
    DEBUG: bool = True
    
    # Database
    DATABASE_URL: str = "postgresql://postgres:password@localhost:5432/oidd_rec1"
    
    # API
    API_V1_PREFIX: str = "/api/v1"
    
    # CORS
    BACKEND_CORS_ORIGINS: list = ["http://localhost:3000"]
    
    # Zalo
    ZALO_ACCESS_TOKEN: str = ""
    ZALO_GROUP_ID: str = ""
    
    class Config:
        env_file = ".env"

settings = Settings()
```

### Frontend (Flutter)

**File: `lib/core/constants/api_constants.dart`**
```dart
class ApiConstants {
  static const String baseUrl = 'http://localhost:8000/api/v1';
  
  // Upload endpoints
  static const String uploadProducts = '$baseUrl/upload/excel/products';
  static const String uploadCustomers = '$baseUrl/upload/excel/customers';
  
  // Dashboard endpoints
  static const String dashboardOverview = '$baseUrl/dashboard/overview';
  static const String dashboardKpis = '$baseUrl/dashboard/kpis';
  
  // Analytics endpoints
  static const String analyticsRfm = '$baseUrl/analytics/rfm';
  static const String analyticsCohort = '$baseUrl/analytics/cohort';
}
```

---

## 9. Performance Optimization

### Database Optimization

```sql
-- Indexes for common queries
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_customers_phone ON customers(phone);
CREATE INDEX idx_products_category ON products(category_id);

-- Materialized views for heavy analytics
CREATE MATERIALIZED VIEW mv_daily_sales AS
SELECT 
  DATE(order_date) as date,
  branch_id,
  COUNT(*) as order_count,
  SUM(total_amount) as total_revenue
FROM orders
GROUP BY DATE(order_date), branch_id;

-- Refresh strategy
REFRESH MATERIALIZED VIEW CONCURRENTLY mv_daily_sales;
```

### Backend Optimization

```python
# Use async/await for I/O operations
@router.get("/dashboard/overview")
async def get_dashboard_overview(db: AsyncSession = Depends(get_db)):
    # Parallel queries
    kpis_task = asyncio.create_task(get_kpis(db))
    alerts_task = asyncio.create_task(get_alerts(db))
    
    kpis, alerts = await asyncio.gather(kpis_task, alerts_task)
    return {"kpis": kpis, "alerts": alerts}

# Caching for expensive queries
from functools import lru_cache

@lru_cache(maxsize=128)
def calculate_rfm(customer_id: int):
    # Expensive calculation
    pass
```

### Frontend Optimization

```dart
// Lazy loading for large lists
ListView.builder(
  itemCount: customers.length,
  itemBuilder: (context, index) {
    return CustomerCard(customer: customers[index]);
  },
)

// Pagination
class DashboardProvider extends ChangeNotifier {
  int _page = 1;
  int _pageSize = 50;
  
  Future<void> loadMore() async {
    _page++;
    await fetchData();
  }
}
```

---

## 10. Security Considerations

### For MVP (Single User, Local)

```python
# Minimal security for Phase 1
# - No authentication (single user)
# - No encryption (local network)
# - Basic input validation

# Input validation
from pydantic import BaseModel, validator

class ProductCreate(BaseModel):
    name: str
    price: float
    
    @validator('price')
    def price_must_be_positive(cls, v):
        if v <= 0:
            raise ValueError('Price must be positive')
        return v
```

### For Future (Phase 2+)

```python
# Add authentication
from fastapi.security import HTTPBearer
from jose import jwt

security = HTTPBearer()

@router.get("/protected")
async def protected_route(token: str = Depends(security)):
    payload = jwt.decode(token, SECRET_KEY)
    return {"user": payload}
```

---

## 11. Monitoring & Logging

### Backend Logging

```python
import logging
from logging.handlers import RotatingFileHandler

# Setup logger
logger = logging.getLogger("oidd_rec1")
logger.setLevel(logging.INFO)

handler = RotatingFileHandler(
    "logs/app.log", 
    maxBytes=10*1024*1024,  # 10MB
    backupCount=5
)

formatter = logging.Formatter(
    '%(asctime)s - %(name)s - %(levelname)s - %(message)s'
)
handler.setFormatter(formatter)
logger.addHandler(handler)

# Usage
logger.info("Excel file uploaded: products.xlsx")
logger.error("Failed to parse row 123", exc_info=True)
```

### Error Tracking

```python
# Custom exception handler
from fastapi import Request
from fastapi.responses import JSONResponse

@app.exception_handler(Exception)
async def global_exception_handler(request: Request, exc: Exception):
    logger.error(f"Unhandled exception: {exc}", exc_info=True)
    return JSONResponse(
        status_code=500,
        content={"detail": "Internal server error"}
    )
```

---

## 12. Testing Strategy

### Backend Tests

```python
# tests/test_analytics/test_rfm.py
import pytest
from app.analytics.rfm import calculate_rfm_scores

def test_rfm_calculation():
    # Mock data
    customer_data = {
        "last_purchase_date": "2024-11-20",
        "total_orders": 10,
        "total_spent": 5000000
    }
    
    scores = calculate_rfm_scores(customer_data)
    
    assert scores["recency_score"] >= 1
    assert scores["recency_score"] <= 5
    assert scores["frequency_score"] >= 1
    assert scores["monetary_score"] >= 1
```

### Frontend Tests

```dart
// test/widget/kpi_card_test.dart
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('KPI Card displays correct value', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: KpiCard(
          title: 'Doanh thu',
          value: '1,200,000,000',
          trend: 12.5,
        ),
      ),
    );
    
    expect(find.text('Doanh thu'), findsOneWidget);
    expect(find.text('1,200,000,000'), findsOneWidget);
  });
}
```

---

## 13. Next Steps

1. ✅ Review this architecture document
2. ⏭️ Read `003_data_model.md` for detailed database schema
3. ⏭️ Read `012_deployment_guide.md` for setup instructions
4. ⏭️ Start development following `013_development_roadmap.md`

---

**Document Owner:** COO  
**Created by:** Cascade AI  
**Date:** 24/11/2025  
**Version:** 1.0  
**Status:** Draft
