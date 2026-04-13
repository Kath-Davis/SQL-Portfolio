# SQL Budget System  
A fully relational SQL Server project that models a complete personal budgeting system, including categories, budget items, subscriptions, debt payments, income sources, savings, and real transaction history.  

This project demonstrates database design, foreign key modeling, reproducible ETL workflows, identity reseeding, and clean SQL scripting suitable for analytics, auditing, and portfolio presentation.

---

## 📂 Project Structure
/data categories.csv budget_items.csv subscriptions.csv other_items.csv income_sources.csv debt_items.csv savings.csv transactions.csv
/sql create_tables.sql insert_data.sql reset_database.sql
README.md

---

## 🧱 Database Schema Overview

### **Core Tables**
- **categories**  
  High‑level spending groups (Housing, Utilities, Groceries, etc.).

- **budget_items**  
  Planned or recurring budget allocations tied to a category.

- **transactions**  
  Actual financial activity with dates, amounts, and notes.

### **Supporting Tables**
- **subscriptions** — recurring monthly services  
- **other_items** — miscellaneous spending  
- **income_sources** — paychecks and side income  
- **debt_items** — loans and credit accounts  
- **savings** — savings buckets and balances  

---

## 🔗 Foreign Key Relationships

| Child Table     | Column       | Parent Table | Column       |
|-----------------|--------------|--------------|--------------|
| budget_items    | category_id  | categories   | category_id  |
| transactions    | category_id  | categories   | category_id  |

All other tables are standalone lookup or fact tables.

---

## 🔄 Reset & Seed Workflow

This project uses a **DELETE + reseed** workflow instead of `TRUNCATE` to avoid foreign key conflicts.  
This ensures the database can be reset and reloaded **reliably every time**.

### **Reset Logic (FK‑Safe)**

1. Delete child tables first  
2. Delete parent tables last  
3. Reseed identities to 0  
4. Insert lookup data  
5. Insert budget items  
6. Insert March 2024 transactions  

This guarantees reproducible results and predictable identity values.

---

## 📥 insert_data.sql (Summary)

The `insert_data.sql` script:

- Resets all tables using `DELETE` + `DBCC CHECKIDENT`
- Loads lookup tables (categories, subscriptions, savings, etc.)
- Loads budget items tied to categories
- Loads March 2024 real transaction data
- Ensures all IDs and relationships are consistent

This script is **safe to re-run** at any time.

---

## ▶️ How to Run the Project

1. Run `create_tables.sql` to build the schema.  
2. Run `insert_data.sql` to reset and seed all tables.  
3. Query the tables to explore the dataset.  

Optional: Use `reset_database.sql` if you prefer a dedicated reset script.

---

## 📊 Skills Demonstrated

- Relational database design  
- Foreign key modeling  
- Identity reseeding  
- ETL‑style reset scripting  
- SQL Server system catalog querying  
- Data integrity enforcement  
- Clean, reproducible project structure  
- Realistic financial dataset modeling  

---

## 🚀 Future Enhancements

- Stored procedures for reporting  
- Views for monthly summaries  
- Budget vs. actual variance calculations  
- Power BI or Python analytics integration  
- Automated monthly rollovers  

---

## 📝 Notes

This project is designed to be **portfolio‑ready** and demonstrates the ability to build a complete, reproducible SQL system with clean structure, integrity constraints, and realistic financial data.# SQL-Portfolio
# SQL-Portfolio
