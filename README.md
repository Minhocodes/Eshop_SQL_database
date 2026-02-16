# eShop SQL Database

This repository contains a relational database project for an e-shop system developed using MariaDB/MySQL.

The database simulates a basic retail environment including products, customers, employees, orders, invoicing, discounts, and reporting views.

---

## 📦 Database Overview

Database name: `eshop`  
Engine: InnoDB  
Server: MariaDB 10.2  

The system models:

- Products (zbozi)
- Categories (kategorie)
- Suppliers (dodavatel)
- Customers (zakaznici)
- Employees (zamestnanec)
- Employee positions (pozice_zam)
- Orders (objednavka)
- Invoice items (fakturace)
- Discounts (slevy)

---

## 🗂 Database Structure

### Main Tables

- `zbozi` – product catalog  
- `kategorie` – product categories  
- `dodavatel` – suppliers  
- `zakaznici` – customers  
- `zamestnanec` – employees  
- `pozice_zam` – job positions and salaries  
- `objednavka` – orders  
- `fakturace` – order items  
- `slevy` – discount history  

---

## 🔗 Relationships

- Foreign key constraints between products, orders, customers, and employees  
- Self-referencing relationship in `zamestnanec` (supervisor hierarchy)  
- Many-to-many relationship between orders and products via `fakturace`  

---

## ⚙️ Advanced Features

### Function
- `f_celkovy_obrat()`  
  Returns total turnover (sum of all invoices).

### Procedure
- `naplnit_slevy()`  
  Automatically generates random discounts for all products.

### Trigger
- `trg_snizeni_skladu`  
  Automatically decreases stock quantity after invoice insertion.

### Views
- `v_objednavky` – overview of orders with total price  
- `v_prehled_objednavek` – extended order overview including customer and employee  

---

## 📊 Features Implemented

- Primary and foreign keys
- Unique constraints
- Full-text indexing
- Stored procedures
- Stored functions
- Triggers
- Views
- Aggregations (SUM, GROUP BY)
- HAVING clause filtering
- Cursor usage in procedure

---

## 🚀 How to Run

1. Open MariaDB / MySQL.
2. Import the SQL dump file:

```sql
SOURCE eshopnew.sql;
