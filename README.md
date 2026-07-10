# 🏦 Banking Data Warehouse with dbt

A Data Warehouse project built using **dbt (Data Build Tool)** to transform banking data from the **Union_Bank** source database into a **Star Schema** in SQL Server.

## 🚀 Technologies

- dbt Core
- SQL Server
- T-SQL
- Data Warehousing
- Star Schema
- Incremental Models

---

## 📂 Project Structure

```
models
├── fact
│   └── factTransaction.sql
├── source
│   └── sources.yml
├── stg
│   ├── dim_accountCustomer.sql
│   ├── dim_transaction.sql
│   └── dimDate.sql
└── schema.yml
```

---

## 📊 Data Flow

```
Union_Bank
     │
     ▼
dbt Models
     │
     ▼
Banking_DWH_DBT
```

---

## ⭐ Models

- **dim_accountCustomer**: Combines customer, account, and card information.
- **dim_transaction**: Stores transaction type information.
- **dimDate**: Date dimension generated from transaction dates.
- **factTransaction**: Incremental fact table storing banking transactions.

---

## 🔄 Incremental Loading

The fact table uses dbt Incremental Materialization to load only new transactions.

---

## 🧪 Data Quality Tests

Implemented schema tests for:

- Unique Primary Keys
- Not Null Constraints

Executed successfully using:

```bash
dbt test
```

---

## 📸 dbt Lineage

![dbt Lineage](images/Lineage%20Graph.png)

---

## ▶️ Run the Project

```bash
dbt run
```

Build all models:

```bash
dbt build
```

Generate documentation:

```bash
dbt docs generate
```

Serve documentation:

```bash
dbt docs serve
```

---

## 👨‍💻 Author

**Abdallah Moataz**

Junior Data Engineer