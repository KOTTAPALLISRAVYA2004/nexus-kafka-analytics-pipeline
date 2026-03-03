# Nexus Kafka Analytics Pipeline  
### Real-Time E-Commerce Data Engineering Project  
Kafka → Snowflake → dbt → Analytics

---

## Project Overview

This project demonstrates a modern end-to-end data engineering pipeline that processes streaming e-commerce event data and transforms it into analytics-ready reporting tables.

The pipeline simulates a production-style architecture used in modern data platforms.

It performs:

- Real-time event ingestion  
- Raw data storage in Snowflake  
- Data transformation using dbt  
- Historical tracking (SCD Type-2)  
- Analytics modeling for reporting  

---

## Architecture

```
Kafka Topics (Streaming Events)
        ↓
Snowflake RAW Schema (JSON / VARIANT)
        ↓
dbt Sources Layer
        ↓
Staging Models (Clean & Typed Data)
        ↓
Intermediate Models (Business Logic)
        ↓
Mart Models (Fact & Dimension Tables)
        ↓
Snapshots (Customer History Tracking)
        ↓
BI / Dashboards / Reporting
```

---

## Data Domains

This project processes five event streams:

| Domain | Description |
|--------|------------|
| Orders | Customer purchase transactions |
| Payments | Payment confirmations and statuses |
| Page Views | Website browsing behavior |
| Cart Events | Add / Remove items from cart |
| Customer Updates | Profile updates and changes |

---

## Snowflake RAW Layer

Kafka events are stored in Snowflake as JSON using VARIANT columns.

Each RAW table contains:

- `RECORD_CONTENT` → Business event data  
- `RECORD_METADATA` → Kafka metadata (optional)  

The RAW layer preserves data exactly as received (no transformations).

---

## dbt Transformation Layers

### 🔹 Sources Layer
Defines references to Snowflake RAW tables.  
No transformations occur here.

---

### 🔹 Staging Layer
Purpose:
- Extract JSON fields  
- Cast to proper data types  
- Standardize column names  
- Clean text fields  
- Remove invalid values  

Materialization: `VIEW`

---

### 🔹 Intermediate Layer
Purpose:
- Join related datasets  
- Apply business logic  
- Prepare analysis-ready datasets  

Materialization: `VIEW`

---

### 🔹 Mart Layer
Final reporting layer containing:

- Fact tables (orders, revenue, activity)  
- Dimension tables (customers)  

Materialization: `TABLE`

These models are optimized for BI tools.

---

## Snapshots (SCD Type-2)

Customer profile changes are tracked over time using dbt snapshots.

This enables:

- Historical customer analysis  
- Tracking profile changes  
- Full customer lifecycle reporting  

Run snapshots:

```bash
dbt snapshot
```

---

##  Project Structure

```
nexus-kafka/
│
├── NEXUS_KAFKA_DBT/
│   ├── models/
│   │   ├── staging/
│   │   ├── intermediate/
│   │   └── mart/
│   ├── snapshots/
│   ├── macros/
│   ├── tests/
│   ├── dbt_project.yml
│   └── packages.yml
│
├── cart_events-snowflake.json
├── customer_updates-snowflake.json
├── docker-compose.json
├── orders-snowflake.json
├── page_views-snowflake.json
├── payments-snowflake.json
└── README.md
```

---

## 🛠️ Technologies Used

- Snowflake — Cloud Data Warehouse  
- dbt — Transformation Framework  
- Apache Kafka — Event Streaming  
- Python — Environment Management  
- VS Code — Development  

---

## Setup Instructions

### 1 Create Virtual Environment

```bash
python -m venv env
env\Scripts\activate
```

---

### 2 Install Dependencies

```bash
pip install -r requirements.txt
```

---

### 3 Configure Snowflake Connection

Create:

```
~/.dbt/profiles.yml
```

Add your Snowflake credentials.

---

### 4 Install dbt Packages

```bash
dbt deps
```

---

### 5 Validate Connection

```bash
dbt debug
```

---

##  Running the Pipeline

Build all models:

```bash
dbt run
```

Run tests:

```bash
dbt test
```

Run snapshots:

```bash
dbt snapshot
```

Generate documentation:

```bash
dbt docs generate
dbt docs serve
```

---

## Output Tables

After execution, Snowflake will contain:

- Clean staging tables  
- Business intermediate models  
- Fact order metrics  
- Customer dimension table  
- Customer activity model  
- Historical snapshot table  

These tables are ready for dashboards and analytics.

---

## Security Best Practices

- Private keys are excluded via `.gitignore`  
- Sensitive credentials are not stored in Git  
- Secrets should be managed via environment variables  

---

## Skills Demonstrated

- Real-time data architecture  
- Cloud data warehousing  
- Analytics engineering  
- JSON transformation  
- Dimensional modeling  
- Data quality testing  
- SCD Type-2 implementation  
- Git version control  

---

## Author

## Kottapalli Sravya  
Data Engineering Project