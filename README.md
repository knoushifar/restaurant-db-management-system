# Restaurant Database Management System

A MySQL database design project for managing a restaurant's core operations, including foods, ingredients, customers, orders, payments, discounts, employees, and duties.

This repository contains the database schema, sample data, analytical SQL queries, and database design diagrams.

## Project Overview

The goal of this project is to design a relational database for a restaurant management system. The database supports:

- Food menu and recipe storage
- Ingredient inventory tracking
- Customer order management
- Payment and discount handling
- Employee roles, shifts, salaries, and duties
- Order preparation assignment to employees
- Customer scoring and order analysis

## Database Design

The system includes the following main entities:

- `Ingredients`
- `Food`
- `Customer`
- `Orders`
- `Payment`
- `Discount`
- `Employee`
- `Duty`

Many-to-many relationships are handled using junction tables:

- `IngredientFood`
- `FoodOrder`
- `PaymentDiscount`
- `EmployeeDuty`
- `OrderEmployee`

## Repository Structure

```text
restaurant-db-management/
├── sql/
│   ├── 01_schema.sql
│   ├── 02_sample_data.sql
│   └── 03_analysis_queries.sql
├── docs/
│   ├── diagrams/
│   │   ├── er-diagram.png
│   │   └── relational-schema.png
│   └── reports/
│       └── restaurant-management-system-description-fa.pdf
├── .gitignore
├── LICENSE
└── README.md
```

## How to Run

### 1. Create a MySQL database

```sql
CREATE DATABASE restaurant_db;
USE restaurant_db;
```

### 2. Run the schema file

```bash
mysql -u your_username -p restaurant_db < sql/01_schema.sql
```

### 3. Insert sample data

```bash
mysql -u your_username -p restaurant_db < sql/02_sample_data.sql
```

### 4. Run analysis queries

```bash
mysql -u your_username -p restaurant_db < sql/03_analysis_queries.sql
```

You can also copy individual queries from `03_analysis_queries.sql` and run them inside MySQL Workbench, phpMyAdmin, DBeaver, or another SQL client.

## Example Queries

The project includes queries for:

- Average score of each food
- Most ordered food by a specific customer
- Discounts applied to an order
- Duties assigned to an employee
- Number of orders prepared by each employee
- Employee with the highest salary
- Most expensive food
- Customer with the highest payment total in a date interval
- Most ordered foods
- Employees working full shifts
- Average order score by employee

## Notes

- The database is written for MySQL.
- `AUTO_INCREMENT`, `ENUM`, and `CHECK` constraints are used in the schema.
- Sample data is included for testing and demonstration.
- Diagrams are included in `docs/diagrams/` to explain the ER model and relational schema.

## Future Improvements

Possible improvements include:

- Add stored procedures for placing orders
- Add triggers for ingredient inventory updates
- Add views for sales reports
- Add indexes for frequently queried columns
- Add a simple Python or web interface for interacting with the database

## License

This project is licensed under the MIT License. See the `LICENSE` file for details.
